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


function registrar_log($nivell, $missatge) {

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    switch ($nivell) {
        "INFO" { "$data [INFO] $missatge" | Out-File "$logs\crear_grups.log" -Append }
        "WARN" { "$data [WARN] $missatge" | Out-File "$logs\crear_grups.warn" -Append }
        "ERR"  { "$data [ERR] $missatge" | Out-File "$logs\crear_grups.err" -Append }
    }

}