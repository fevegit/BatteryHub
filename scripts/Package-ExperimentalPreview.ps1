[CmdletBinding()]
param([Parameter(Mandatory)][string]$OutputDirectory)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$out = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $out) { throw "Output exists: $out. Choose a fresh directory." }
$exe = Join-Path $root 'target\portable\BatteryHub-Central.exe'
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'Run Build-ExperimentalPreview.ps1 first.' }
$version = (Get-Content (Join-Path $root 'VERSION') -Raw).Trim()
$sourceCommit = (git -C $root rev-parse HEAD).Trim()
if ($LASTEXITCODE -ne 0) { throw 'Could not identify source commit.' }
$label = 'v' + ($version -replace '\.0$', '')
$stage = Join-Path $out 'BatteryHub-Native-Preview'
New-Item -ItemType Directory -Path $stage | Out-Null
foreach ($name in @('README.md','README.es.md','LICENSE','THIRD_PARTY_NOTICES.md')) { Copy-Item -LiteralPath (Join-Path $root $name) -Destination $stage }
$resStage = Join-Path $stage 'res'
New-Item -ItemType Directory -Path $resStage | Out-Null
Copy-Item -LiteralPath (Join-Path $root 'res\publication-taskbar-candidates.png') -Destination $resStage
$docsStage = Join-Path $stage 'docs'
New-Item -ItemType Directory -Path $docsStage | Out-Null
foreach ($name in @('BUILDING.md','COMPATIBILITY.md','experimental-xaml-layout.md')) {
    Copy-Item -LiteralPath (Join-Path $root "docs\$name") -Destination $docsStage
}
foreach ($name in @('CONTRIBUTING.md','SECURITY.md','CODE_OF_CONDUCT.md')) {
    Copy-Item -LiteralPath (Join-Path $root $name) -Destination $stage
}
$benchStage = Join-Path $stage 'bench'
New-Item -ItemType Directory -Path $benchStage | Out-Null
Copy-Item -LiteralPath (Join-Path $root 'bench\RESULTS.md') -Destination $benchStage
Copy-Item -LiteralPath $exe -Destination (Join-Path $stage 'BatteryHub-Central.exe')
$sourceArchive = Join-Path $stage 'BatteryHub-source.zip'
git -C $root archive --format=zip --output=$sourceArchive HEAD
if ($LASTEXITCODE -ne 0) { throw 'Could not create the matching BatteryHub source archive.' }
@"
BatteryHub $version — experimental native taskbar preview.

Portable only. BatteryHub-Central.exe bundles the native host and Explorer adapter, extracts them to a uniquely named TEMP directory, then starts the isolated supervisor. BatteryHub-source.zip contains the corresponding source; THIRD_PARTY_NOTICES.md preserves upstream credits. No installer, updater, PDB or user data is included. Review docs/COMPATIBILITY.md and docs/experimental-xaml-layout.md before running. Exact Windows/taskbar gates remain in force; unsupported configurations must use the tray fallback. This candidate was run on Windows 11 x64 build 26300.9818; see docs/COMPATIBILITY.md for the tested scope.
"@ | Set-Content -LiteralPath (Join-Path $stage 'NATIVE-PREVIEW.txt') -Encoding utf8
[ordered]@{schema=1;product='BatteryHub';version=$version;sourceCommit=$sourceCommit;channel='native-preview';architecture='windows-x64';experimental=$true;remoteUpdatesEnabled=$false} |
    ConvertTo-Json -Compress | Set-Content -LiteralPath (Join-Path $stage 'package.json') -Encoding ascii
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = Join-Path $out "BatteryHub-$label-windows-x64-native-preview.zip"
[IO.Compression.ZipFile]::CreateFromDirectory($stage,$zip,[IO.Compression.CompressionLevel]::Optimal,$true)
$hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
"$hash  $([IO.Path]::GetFileName($zip))" | Set-Content -LiteralPath (Join-Path $out 'SHA256SUMS.txt') -Encoding ascii
Write-Host "Packaged $zip (SHA-256 $hash). No application started."