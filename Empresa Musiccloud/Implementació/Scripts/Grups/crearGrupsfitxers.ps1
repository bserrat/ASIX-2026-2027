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


function llegir_csv {

    try {

        $grups = Import-Csv $fitxer -ErrorAction Stop

        registrar_log "INFO" "Fitxer CSV llegit correctament"

        foreach ($grup in $grups) {

            $nom = $grup.Nom
            $ruta = $grup.Ruta

            crear_grup $nom $ruta

        }

    }
    catch {

        registrar_log "ERR" "Error llegint el fitxer CSV"

    }

}