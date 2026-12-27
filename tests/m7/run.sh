#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/../.." && pwd)
work=$(mktemp -d)
container=""
image=""
cleanup() {
  if [[ -n "$container" ]]; then docker rm -f "$container" >/dev/null 2>&1 || true; fi
  if [[ -n "$image" ]]; then docker image rm "$image" >/dev/null 2>&1 || true; fi
  rm -rf "$work"
}
trap cleanup EXIT
hive="$work/hive"
dotnet new install "$root/template/content" --debug:custom-hive "$hive" >/dev/null
output="$work/production"
dotnet new dotnet-service --debug:custom-hive "$hive" -n Generated.Production -o "$output" \
  --dotnet-version net10.0 --authentication none --observability opentelemetry --container true --ci-provider github-actions >/dev/null
dotnet build "$output/Generated.Production.csproj" -c Release --nologo
test -f "$output/Dockerfile"
test -f "$output/.github/workflows/ci.yml"
test -f "$output/Observability/ObservabilityExtensions.cs"
test -f "$output/Directory.Packages.props"
grep -q "dotnet/sdk:10.0" "$output/Dockerfile"
grep -q "dotnet/aspnet:10.0-alpine" "$output/Dockerfile"
if command -v docker >/dev/null; then
  container="generated-production-net10-0-$RANDOM"
  image="$container:test"
  docker build -t "$image" "$output" >/dev/null
  docker run -d --rm --name "$container" -p 127.0.0.1::8080 \
    -e ASPNETCORE_ENVIRONMENT=Production -e OTEL_EXPORTER_OTLP_ENDPOINT=http://127.0.0.1:4317 "$image" >/dev/null
  port=$(docker port "$container" 8080/tcp | sed 's/.*://')
  healthy=0
  for _ in {1..30}; do
    if curl --fail --silent --show-error "http://127.0.0.1:$port/health/live" >/dev/null; then healthy=1; break; fi
    sleep 1
  done
  if [[ "$healthy" != "1" ]]; then
    docker logs "$container" >&2
    echo "Container liveness probe failed for .NET 10." >&2
    exit 1
  fi
  swagger_status=$(curl --silent --show-error --output /dev/null --write-out '%{http_code}' "http://127.0.0.1:$port/swagger/index.html")
  if [[ "$swagger_status" != "404" ]]; then
    echo "Expected Swagger to return 404 in Production, got $swagger_status." >&2
    exit 1
  fi
elif [[ "${REQUIRE_DOCKER:-0}" == "1" ]]; then
  echo "Docker is required for this validation run." >&2; exit 1
fi
lean="$work/lean"
dotnet new dotnet-service --debug:custom-hive "$hive" -n Generated.Lean -o "$lean" --dotnet-version net10.0 --observability none --container false --ci-provider none >/dev/null
test ! -e "$lean/Dockerfile"
test ! -d "$lean/.github"
test ! -d "$lean/Observability"
echo "M7 production-readiness checks passed."
