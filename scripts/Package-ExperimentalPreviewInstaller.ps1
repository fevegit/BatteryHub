[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$OutputDirectory,
    [Parameter(Mandatory)][string]$InnoCompiler
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$out = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $out) { throw "Output exists: $out. Choose a fresh directory." }
$InnoCompiler = (Resolve-Path -LiteralPath $InnoCompiler).Path
if ([IO.Path]::GetFileName($InnoCompiler) -ine 'ISCC.exe') { throw 'Specify Inno Setup ISCC.exe.' }
$version = (Get-Content -LiteralPath (Join-Path $root 'VERSION') -Raw).Trim()
$sourceCommit = (git -C $root rev-parse HEAD).Trim()
if ($LASTEXITCODE -ne 0) { throw 'Could not identify source commit.' }
if ($version -notmatch '^\d+\.\d+\.\d+$') { throw 'BatteryHub VERSION is malformed.' }
$exe = Join-Path $root 'target\portable\BatteryHub-Central.exe'
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'Build the native portable candidate first.' }
$stage = Join-Path $out 'BatteryHub-Native-Preview'
New-Item -ItemType Directory -Path $stage -Force | Out-Null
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
Copy-Item -LiteralPath (Join-Path $root 'res\batteryhub.ico') -Destination (Join-Path $stage 'batteryhub.ico')
@"
BatteryHub $version — experimental native taskbar preview.

The setup installs the portable native preview under the current user's profile. It bundles the native host and Explorer adapter, uses isolated portable preferences, and does not replace stable BatteryHub. No updater, PDB, signing key or user data is included. Use Windows Apps to uninstall it.
"@ | Set-Content -LiteralPath (Join-Path $stage 'NATIVE-PREVIEW.txt') -Encoding utf8
[ordered]@{schema=1;product='BatteryHub';version=$version;sourceCommit=$sourceCommit;channel='native-preview';architecture='windows-x64';experimental=$true;remoteUpdatesEnabled=$false} |
    ConvertTo-Json -Compress | Set-Content -LiteralPath (Join-Path $stage 'package.json') -Encoding ascii
$iss = Join-Path $out 'BatteryHub-NativePreview.iss'
Copy-Item -LiteralPath (Join-Path $root 'packaging\BatteryHub-NativePreview.iss') -Destination $iss
& $InnoCompiler "/DVersion=$version" $iss
if ($LASTEXITCODE -ne 0) { throw "ISCC failed: $LASTEXITCODE" }
$setup = Join-Path $out "BatteryHub-$version-windows-x64-native-preview-setup.exe"
if (-not (Test-Path -LiteralPath $setup -PathType Leaf)) { throw 'Native installer output missing.' }
@($setup,$iss) | ForEach-Object {
    $hash = (Get-FileHash -LiteralPath $_ -Algorithm SHA256).Hash.ToLowerInvariant()
    "$hash  $([IO.Path]::GetFileName($_))"
} | Set-Content -LiteralPath (Join-Path $out 'SHA256SUMS.txt') -Encoding ascii
Write-Host "PASS: native installer created at $setup. Nothing installed or launched."