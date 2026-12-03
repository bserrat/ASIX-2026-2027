$fitxer = Join-Path $PSScriptRoot "ous.csv"
$logs = Join-Path $PSScriptRoot "logs"


function crear_carpeta_logs {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}
