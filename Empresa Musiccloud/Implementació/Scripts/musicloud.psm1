Import-Module ActiveDirectory

function crear_carpeta_logs($logs) {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}