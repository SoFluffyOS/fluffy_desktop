param(
    [switch]$BuildWeb,
    [switch]$BuildWindows,
    [switch]$Offline
)
$ErrorActionPreference = 'Stop'

function Invoke-DesktopCheck([string]$Tool, [string[]]$Arguments) {
    # Windows PowerShell treats redirected native warnings as errors.
    $ErrorActionPreference = 'Continue'
    & $Tool @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Tool $Arguments failed" }
}

Push-Location (Join-Path $PSScriptRoot '..')
try {
    if (-not (Test-Path -LiteralPath 'packages/sofluffy_ui/pubspec.yaml')) {
        throw 'Initialize the sofluffy_ui submodule first: git submodule update --init'
    }
    # The UI is built on sofluffy_ui alone.
    $material = Get-ChildItem packages/fluffy_*, examples/playground -Recurse -Include *.dart, pubspec.yaml |
        Where-Object FullName -NotMatch '[\\/](build|\.dart_tool|ephemeral)[\\/]' |
        Select-String -Pattern 'material_ui|cupertino_ui|package:flutter/(material|cupertino)'
    if ($material) { throw "Use sofluffy_ui instead of Material or Cupertino.`n$($material -join "`n")" }

    $resolve = @('pub', 'get')
    if ($Offline) { $resolve += '--offline' }
    Invoke-DesktopCheck flutter $resolve
    Invoke-DesktopCheck dart @('format', '--output=none', '--set-exit-if-changed', 'packages/fluffy_desktop_core', 'packages/fluffy_design', 'packages/fluffy_window_manager', 'packages/fluffy_desktop', 'examples/playground/lib', 'examples/playground/test')
    Invoke-DesktopCheck dart @('analyze', '--fatal-infos')

    $members = @(
        'packages/fluffy_desktop_core'
        'packages/fluffy_design'
        'packages/fluffy_window_manager'
        'packages/fluffy_desktop'
        'examples/playground'
    )
    foreach ($member in $members) {
        Write-Host "Testing $member"
        Push-Location $member
        try {
            if ($member -eq 'packages/fluffy_desktop_core') {
                # Run the Dart test runner with the workspace's Flutter SDK available.
                Invoke-DesktopCheck flutter @('pub', 'run', 'test', '--reporter', 'expanded')
            } else {
                Invoke-DesktopCheck flutter @('test', '--no-pub', '--reporter', 'expanded')
            }
        } finally { Pop-Location }
    }

    Set-Location examples/playground
    if ($BuildWeb) {
        Invoke-DesktopCheck flutter @('build', 'web', '--release', '--no-pub', '--no-web-resources-cdn', '--no-wasm-dry-run')
    }
    if ($BuildWindows) {
        Invoke-DesktopCheck flutter @('build', 'windows', '--release', '--no-pub')
    }
} finally { Pop-Location }
