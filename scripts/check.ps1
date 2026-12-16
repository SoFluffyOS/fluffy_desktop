param([switch]$BuildWeb)
$ErrorActionPreference = 'Stop'

function Invoke-DesktopCheck([string]$Tool, [string[]]$Arguments) {
    # Windows PowerShell treats redirected native warnings as errors.
    $ErrorActionPreference = 'Continue'
    & $Tool @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Tool $Arguments failed" }
}

Push-Location (Join-Path $PSScriptRoot '..')
try {
    Invoke-DesktopCheck flutter @('pub', 'get')
    Invoke-DesktopCheck dart @('format','--output=none','--set-exit-if-changed','packages','examples/playground/lib','examples/playground/test')
    Invoke-DesktopCheck dart @('analyze', '--fatal-infos')
    foreach ($member in @('packages/fluffy_desktop_core','packages/fluffy_design','packages/fluffy_window_manager','packages/fluffy_desktop','examples/playground')) {
        Push-Location $member
        try {
            Invoke-DesktopCheck flutter @('test','--no-pub','--reporter','expanded')
            if ($BuildWeb -and $member -eq 'examples/playground') {
                Invoke-DesktopCheck flutter @('build','web','--release','--no-pub','--no-web-resources-cdn','--no-wasm-dry-run')
            }
        } finally { Pop-Location }
    }
} finally { Pop-Location }
