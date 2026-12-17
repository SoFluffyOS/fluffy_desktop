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
        throw 'Initialize the sofluffy_ui submodule first. Run git submodule update --init --recursive.'
    }
    # Check owned sources only. Build folders can contain links to the SDK cache.
    $sources = @('packages/fluffy_*/lib', 'packages/fluffy_*/test', 'examples/playground/lib', 'examples/playground/test')
    $files = @(Get-Item -Path 'pubspec.yaml', 'packages/fluffy_*/pubspec.yaml', 'examples/playground/pubspec.yaml')
    $folders = Get-Item -Path $sources
    $files += Get-ChildItem -LiteralPath $folders.FullName -Recurse -File -Filter '*.dart'
    $forbidden = $files | Select-String -Pattern 'material_ui|cupertino_ui|package:flutter/(material|cupertino)|uses-material-design\s*:\s*true'
    if ($forbidden) { throw "Use sofluffy_ui for desktop controls.`n$($forbidden -join "`n")" }
    $screenshots = Get-ChildItem -LiteralPath docs -Recurse -File | Where-Object Extension -Match '^\.(png|jpe?g)$'
    if ($screenshots) { throw "Save documentation screenshots as WebP.`n$($screenshots -join "`n")" }

    $resolve = @('pub', 'get', '--enforce-lockfile')
    if ($Offline) { $resolve += '--offline' }
    Invoke-DesktopCheck flutter $resolve
    Invoke-DesktopCheck dart @('format', '--output=none', '--set-exit-if-changed', 'packages/fluffy_desktop_core', 'packages/fluffy_local_files', 'packages/fluffy_design', 'packages/fluffy_window_manager', 'packages/fluffy_desktop', 'examples/playground/lib', 'examples/playground/test')
    Invoke-DesktopCheck dart @('analyze', '--fatal-infos')

    $members = @(
        'packages/fluffy_desktop_core'
        'packages/fluffy_local_files'
        'packages/fluffy_design'
        'packages/fluffy_window_manager'
        'packages/fluffy_desktop'
        'examples/playground'
    )
    foreach ($member in $members) {
        Write-Host "Testing $member"
        Push-Location $member
        try {
            if ($member -in @('packages/fluffy_desktop_core', 'packages/fluffy_local_files')) {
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
