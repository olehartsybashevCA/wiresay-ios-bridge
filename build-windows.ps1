# Builds dist\ios-bridge on Windows (x64). Needs uv: https://docs.astral.sh/uv/
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
uv sync -q
uv run pyinstaller --noconfirm --clean --log-level ERROR --onedir --console --name ios-bridge `
    --collect-all pymobiledevice3 --collect-all pmd_pytcp --collect-all pmd_net_addr `
    --recursive-copy-metadata pymobiledevice3 --collect-all apple_compress --collect-all pyimg4 `
    --collect-all pytun_pmd3 `
    --exclude-module jedi --exclude-module parso bridge.py
# pytun_pmd3 carries wintun.dll, which pymobiledevice3 loads on Windows.
# jedi and parso are IPython's optional code completion; the bridge never uses it.
Copy-Item bridge.py, pyproject.toml, uv.lock, LICENSE "dist\ios-bridge\"
# GPL: the exact versions of every library inside, and where their source code is
$sources = uv run --quiet python sources.py
if ($LASTEXITCODE -ne 0) { throw "sources.py failed" }
[IO.File]::WriteAllLines((Join-Path $PWD "dist\ios-bridge\SOURCES.txt"), $sources)
