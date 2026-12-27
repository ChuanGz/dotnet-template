# Changelog

All notable changes to this project will be documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). This project has not published a version yet.

## [Unreleased]

### Changed

- Target .NET 10 LTS for generated services, the option model, CI, and containers. Updated the generated NuGet dependencies.

### Removed

- Contract `0.3.0` removes `net8.0` from `--dotnet-version`. Contract `0.2.0` was the last to accept it.
- Accelerated removal because [.NET 8 support ended on November 10, 2026](https://dotnet.microsoft.com/en-us/platform/support/policy). Existing services can follow the [.NET 10 migration steps](docs/governance/migration-strategy.md#migrate-from-net-8-to-net-10).

### Added

- Centralized generated-project dependency versions in `Directory.Packages.props`.
- Added generated container runtime, liveness, OpenTelemetry startup, and production Swagger checks.
- Added CodeQL and Trivy security gates.

- Initialized the repository foundation and governance documentation.
- Defined the proposed template options, compatibility rules, and supported use cases.
- Added the M1 exit checklist, evidence audit, and milestone progress record.
- Added automated Markdown link validation to the documentation quality workflow.
- Closed M1 after documentation lint and link validation passed on the default branch.
- Clarified repository ownership and moved the evolving option contract to a maintained reference.
- Reframed M2 around .NET-specific adoption and automated enforcement of engineering standards.
- Completed M2 with a .NET standards-adoption matrix, exception rules, baseline editor configuration, and evidence audit.
- Completed M3 with a versioned option contract, executable compatibility validator, automated cases, and CI enforcement.
- Added migration and deprecation policies for long-lived generated projects.
- Corrected the pre-release option contract version to `0.1.0`.
- Completed M4 with an installable API template, aligned API contracts, real API versioning, validation, Problem Details, health checks, security configuration, OpenAPI, and generation CI across supported LTS targets.
- Completed M5 with isolated EF Core persistence for PostgreSQL, SQL Server, and SQLite, database readiness checks, migration and transaction guidance, and provider generation tests.
- Updated the pre-release option contract to `0.2.0` and removed the unimplemented Dapper choice.
