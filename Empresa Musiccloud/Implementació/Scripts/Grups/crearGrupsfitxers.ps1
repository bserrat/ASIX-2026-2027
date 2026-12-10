$carpeta = ".\Grups"
$fitxer = "$carpeta\grups.csv"
$logs = "$carpeta\logs"


function crear_carpeta_logs {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}


function crear_fitxers_logs {

    New-Item -ItemType File -Path "$logs\crear_grups.log" -Force
    New-Item -ItemType File -Path "$logs\crear_grups.warn" -Force
    New-Item -ItemType File -Path "$logs\crear_grups.err" -Force

}