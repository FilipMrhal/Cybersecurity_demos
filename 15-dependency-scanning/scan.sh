#!/usr/bin/env bash
echo "=== Dependency Scanning Demo ==="
echo ""
echo "--- npm audit ---"
cd node-project
npm install 2>/dev/null
npm audit
cd ..

echo ""
echo "--- dotnet list vulnerable packages ---"
cd dotnet-project
dotnet restore
dotnet list package --vulnerable --include-transitive
cd ..
