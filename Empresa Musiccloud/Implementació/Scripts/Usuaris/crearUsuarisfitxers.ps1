Import-Module ActiveDirectory

$carpeta = ".\Empresa Musiccloud\Implementació\Scripts\Usuaris"
$fitxer = "$carpeta\usuaris.csv"
$logs = "$carpeta\logs"

function crear_carpeta_logs {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}

function crear_fitxers_logs {

    New-Item -ItemType File -Path "$logs\crear_usuaris.log" -Force
    New-Item -ItemType File -Path "$logs\crear_usuaris.warn" -Force
    New-Item -ItemType File -Path "$logs\crear_usuaris.err" -Force

}