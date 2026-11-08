# Buduje Echo Sync (Release) i instalator EchoSync_Setup.exe (Inno Setup). Uruchom w PowerShell z tego folderu.
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$msb = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -requires Microsoft.Component.MSBuild -find "MSBuild\**\Bin\MSBuild.exe" | Select-Object -First 1
if (-not $msb) { Write-Host "Brak Visual Studio (MSBuild)" -ForegroundColor Red; exit 1 }
& $msb "EchoSync.sln" /t:Rebuild /p:Configuration=Release /v:minimal
if ($LASTEXITCODE -ne 0) { Write-Host "BŁĄD KOMPILACJI" -ForegroundColor Red; exit 1 }
$iscc = @("$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe", "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe", "$env:ProgramFiles\Inno Setup 6\ISCC.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc) { Write-Host "Brak Inno Setup: winget install JRSoftware.InnoSetup" -ForegroundColor Red; exit 1 }
& $iscc /Q "EchoSync.iss"
if ($LASTEXITCODE -ne 0) { Write-Host "BŁĄD INSTALATORA" -ForegroundColor Red; exit 1 }
Write-Host "OK: $PSScriptRoot\Instalator\EchoSync-Setup-2.4.exe" -ForegroundColor Green
