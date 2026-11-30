$root = Split-Path $PSScriptRoot -Parent
$mvn = Join-Path $root ".tools\apache-maven-3.9.9\bin\mvn.cmd"
$python = Join-Path $root "project\dietweb v0.7\venv\Scripts\python.exe"
if (-not (Test-Path $python)) { $python = "python" }

function Start-Win($workdir, $command) {
    Start-Process powershell -ArgumentList @(
        "-NoExit",
        "-Command",
        "Set-Location -LiteralPath '$workdir'; $command"
    )
}

Start-Win (Join-Path $root "project\library") "& '$mvn' spring-boot:run"
Start-Win (Join-Path $root "project\chatroom") "npm start"
Start-Win (Join-Path $root "project\dietweb v0.7") "& '$python' run.py"
Start-Win (Join-Path $root "portfolio") "python -m http.server 5500"
Start-Sleep -Seconds 2
Start-Process "http://127.0.0.1:5500/"
