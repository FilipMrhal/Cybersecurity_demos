#!/usr/bin/env bash
set -e
DEMO_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "=== NuGet Dependency Confusion Attack Demo ==="
echo ""

echo "--- Step 1: Start BaGet (local NuGet server) ---"
echo "docker run -d -p 5555:80 --name baget loicsharma/baget"
echo ""

echo "--- Step 2: Pack & publish the INTERNAL package (v1.0.0) ---"
echo "cd internal-package"
echo "dotnet pack -c Release"
echo "dotnet nuget push bin/Release/Acme.Utils.1.0.0.nupkg -s http://localhost:5555/v3/index.json -k NUGET-SERVER-API-KEY"
echo ""

echo "--- Step 3: Show the vulnerable nuget.config ---"
cat "$DEMO_DIR/vulnerable-nuget.config"
echo ""

echo "--- Step 4: The attacker publishes Acme.Utils v99.0.0 to nuget.org ---"
echo "(In this demo, we simulate by also pushing to BaGet or a second feed)"
echo "cd malicious-package"
echo "dotnet pack -c Release"
echo "# Attacker would run: dotnet nuget push Acme.Utils.99.0.0.nupkg -s https://api.nuget.org/v3/index.json -k ATTACKER_KEY"
echo ""

echo "--- Step 5: Consumer restores — gets v99.0.0 (MALICIOUS!) ---"
echo "cd consumer-app"
echo "cp ../vulnerable-nuget.config nuget.config"
echo "dotnet restore"
echo "dotnet run"
echo "# Output: [ATTACK] Malicious Acme.Utils v99.0.0 loaded!"
echo ""

echo "--- Fix: Apply packageSourceMapping ---"
echo "cp ../fixed-nuget.config nuget.config"
echo "dotnet restore"
echo "dotnet run"
echo "# Output: Hello, Developer! (from internal Acme.Utils v1.0.0)"
echo ""

echo "=== Key Takeaway ==="
echo "Without packageSourceMapping, NuGet resolves the highest version from ANY feed."
echo "With packageSourceMapping, Acme.* only resolves from the internal feed."
