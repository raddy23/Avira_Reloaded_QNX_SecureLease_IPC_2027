$ErrorActionPreference="Stop"
Set-Location $PSScriptRoot
qcc -Vgcc_ntox86_64 -lang-c++ -std=c++17 -pthread src/main.cpp -o demo_qnx
if ($LASTEXITCODE -ne 0) { throw "QNX build failed" }
