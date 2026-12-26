$ErrorActionPreference = 'Stop'
$homeDir = if ($env:HERMES_HOME) { $env:HERMES_HOME } else { Join-Path $env:LOCALAPPDATA 'hermes' }
$handy = Join-Path $env:LOCALAPPDATA 'Handy/handy.exe'
if (!(Test-Path -LiteralPath $handy -PathType Leaf)) { throw 'Install Handy for your Windows user first: https://github.com/cjpais/Handy/releases/latest' }
if (!(Test-Path -LiteralPath $homeDir -PathType Container)) { throw "Hermes home not found: $homeDir" }
if (!(Get-Command hermes -ErrorAction SilentlyContinue)) { throw 'Hermes CLI was not found on PATH.' }
$list = @(
    @{ Source='plugin.yaml'; Target='plugins/handy-dictation/plugin.yaml' },
    @{ Source='__init__.py'; Target='plugins/handy-dictation/__init__.py' },
    @{ Source='dashboard/manifest.json'; Target='plugins/handy-dictation/dashboard/manifest.json' },
    @{ Source='dashboard/plugin_api.py'; Target='plugins/handy-dictation/dashboard/plugin_api.py' },
    @{ Source='desktop/plugin.js'; Target='desktop-plugins/handy-dictation/plugin.js' }
)
foreach ($pair in $list) {
    $src = Join-Path $PSScriptRoot $pair.Source
    $dst = Join-Path $homeDir $pair.Target
    if (!(Test-Path -LiteralPath $src -PathType Leaf)) { throw "Missing source file: $src" }
    if ((Test-Path -LiteralPath $dst) -and ((Get-FileHash -LiteralPath $src).Hash -ne (Get-FileHash -LiteralPath $dst).Hash)) {
        throw "Refusing to overwrite a different existing file: $dst"
    }
}
foreach ($pair in $list) {
    $dst = Join-Path $homeDir $pair.Target
    if (!(Test-Path -LiteralPath $dst)) {
        New-Item -ItemType Directory -Path (Split-Path -Parent $dst) -Force | Out-Null
        Copy-Item -LiteralPath (Join-Path $PSScriptRoot $pair.Source) -Destination $dst
    }
}
$env:HERMES_HOME = $homeDir
hermes plugins enable handy-dictation --no-allow-tool-override
if ($LASTEXITCODE -ne 0) { throw 'Hermes could not enable the backend plugin.' }
Write-Host 'In Hermes Desktop, open Ctrl+K and choose Reload desktop plugins.'
