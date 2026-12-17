Import-Module ActiveDirectory

function crear_carpeta_logs($logs) {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}

function crear_fitxers_logs($logs, $tipus) {

    New-Item -ItemType File -Path "$logs\crear_$tipus.log" -Force
    New-Item -ItemType File -Path "$logs\crear_$tipus.warn" -Force
    New-Item -ItemType File -Path "$logs\crear_$tipus.err" -Force

}

function registrar_log($logs, $tipus, $nivell, $missatge) {



}