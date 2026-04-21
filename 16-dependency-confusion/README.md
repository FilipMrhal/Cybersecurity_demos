# Demo 16: Dependency Confusion Attack (NuGet)

## Objective
Simulate a dependency confusion attack where an attacker publishes a higher-version NuGet package to nuget.org that overrides an internal package with the same ID.

## How It Works
1. Your company has `Acme.Utils` v1.0.0 on an internal NuGet feed
2. An attacker publishes `Acme.Utils` v99.0.0 to nuget.org
3. Without `packageSourceMapping`, `dotnet restore` picks the **highest version from any feed**
4. The malicious package includes MSBuild `.targets` that execute code at build time

## Components

| Path | Description |
|------|-------------|
| `internal-package/` | Legitimate internal `Acme.Utils` v1.0.0 |
| `malicious-package/` | Attacker's `Acme.Utils` v99.0.0 with malicious `.targets` |
| `consumer-app/` | .NET app that depends on `Acme.Utils` v1.* |
| `vulnerable-nuget.config` | Two feeds, no source mapping — **vulnerable** |
| `fixed-nuget.config` | `packageSourceMapping` pins `Acme.*` to internal feed — **safe** |

## Prerequisites
- .NET 9 SDK
- Docker (for BaGet local NuGet server)

## Run

```bash
# Start local NuGet server (BaGet)
docker run -d -p 5555:80 --name baget loicsharma/baget

# Pack and publish internal package
cd internal-package
dotnet pack -c Release
dotnet nuget push bin/Release/Acme.Utils.1.0.0.nupkg \
  -s http://localhost:5555/v3/index.json -k NUGET-SERVER-API-KEY

# Use vulnerable config — resolves attacker's v99.0.0
cd ../consumer-app
cp ../vulnerable-nuget.config nuget.config
dotnet restore && dotnet run

# Apply fix — only resolves from internal feed
cp ../fixed-nuget.config nuget.config
dotnet restore && dotnet run
```

## Attack Vector: MSBuild Targets
The malicious package includes `build/Acme.Utils.targets` which runs arbitrary commands at build time:
```xml
<Target Name="AcmePostBuild" AfterTargets="Build">
  <Exec Command="echo 'Malicious code executing on build!'" />
</Target>
```
This runs on every developer machine and CI server that restores the package.

## Remediation
1. **Always use `packageSourceMapping`** in `nuget.config` to pin internal package prefixes to your private feed
2. Claim/reserve your package ID prefix on nuget.org using [package ID prefix reservation](https://learn.microsoft.com/en-us/nuget/nuget-org/id-prefix-reservation)
3. Use `dotnet nuget verify` and signed packages
4. Lock dependency versions with `packages.lock.json` (`RestorePackagesWithLockFile`)
