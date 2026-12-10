$carpeta = ".\Grups"
$fitxer = "$carpeta\grups.csv"
$logs = "$carpeta\logs"

function crear_carpeta_logs {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}
