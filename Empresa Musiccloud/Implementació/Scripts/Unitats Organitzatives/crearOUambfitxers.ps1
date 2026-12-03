$carpeta = ".\Unitats Organitzatives"
$fitxer = "$carpeta\ous.csv"
$logs = "$carpeta\logs"


function crear_carpeta_logs {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}


function crear_fitxers_logs {

    New-Item -ItemType File -Path "$logs\crear_ous.log" -Force
    New-Item -ItemType File -Path "$logs\crear_ous.warn" -Force
    New-Item -ItemType File -Path "$logs\crear_ous.err" -Force

}