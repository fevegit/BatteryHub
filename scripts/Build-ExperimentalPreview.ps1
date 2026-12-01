$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Push-Location $root
try {
    cargo +1.99.0-x86_64-pc-windows-msvc build --release --locked --features portable-xaml --bin batteryhub-taskbar --bin batteryhub-experimental-supervisor
    if ($LASTEXITCODE -ne 0) { throw "Cargo build failed: $LASTEXITCODE" }
    $candidate = Join-Path $root 'target\xaml-preview\candidate'
    $run = Join-Path $candidate 'run'
    $hostDir = Join-Path $candidate 'host'
    New-Item -ItemType Directory -Force -Path $run | Out-Null
    Copy-Item -LiteralPath (Join-Path $root 'target\release\batteryhub-taskbar.exe') `
        -Destination (Join-Path $run 'BatteryHub-Experimental.exe') -Force
    Copy-Item -LiteralPath (Join-Path $root 'target\release\batteryhub-experimental-supervisor.exe') `
        -Destination (Join-Path $run 'BatteryHub-Experimental-Supervisor.exe') -Force
    & (Join-Path $PSScriptRoot 'Build-ExperimentalXaml.ps1') -OutputDirectory $hostDir
    if ($LASTEXITCODE -ne 0) { throw "Native bridge build failed: $LASTEXITCODE" }
    $env:BH_PORTABLE_APP = Join-Path $run 'BatteryHub-Experimental.exe'
    $env:BH_PORTABLE_SUPERVISOR = Join-Path $run 'BatteryHub-Experimental-Supervisor.exe'
    $env:BH_PORTABLE_HOST = Join-Path $hostDir 'BatteryHubTaskbarHostTest.exe'
    $env:BH_PORTABLE_ADAPTER = Join-Path $hostDir 'BatteryHubExplorerXamlAdapter.dll'
    cargo +1.99.0-x86_64-pc-windows-msvc build --release --locked --features portable-xaml --bin batteryhub-portable
    if ($LASTEXITCODE -ne 0) { throw "Portable wrapper build failed: $LASTEXITCODE" }
    $portable = Join-Path $root 'target\portable'
    New-Item -ItemType Directory -Force -Path $portable | Out-Null
    Copy-Item -LiteralPath (Join-Path $root 'target\release\batteryhub-portable.exe') `
        -Destination (Join-Path $portable 'BatteryHub-Central.exe') -Force
    Remove-Item Env:\BH_PORTABLE_APP, Env:\BH_PORTABLE_SUPERVISOR, Env:\BH_PORTABLE_HOST, Env:\BH_PORTABLE_ADAPTER -ErrorAction SilentlyContinue
    Get-Item (Join-Path $portable 'BatteryHub-Central.exe') | Select-Object FullName, Length, LastWriteTime
} finally {
    Remove-Item Env:\BH_PORTABLE_APP, Env:\BH_PORTABLE_SUPERVISOR, Env:\BH_PORTABLE_HOST, Env:\BH_PORTABLE_ADAPTER -ErrorAction SilentlyContinue
    Pop-Location
}
