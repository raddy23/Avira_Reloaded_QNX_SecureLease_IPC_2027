$ErrorActionPreference="Stop"
Set-Location $PSScriptRoot
g++ -std=c++17 -pthread src/main.cpp -o demo_host.exe
if ($LASTEXITCODE -ne 0) { throw "Build failed" }
.\demo_host.exe
if ($LASTEXITCODE -ne 0) { throw "Test failed" }
