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


function crear_grup($nom, $ruta) {

    try {

        Get-ADGroup -Identity $nom -ErrorAction Stop

        registrar_log "WARN" "El grup ja existeix: $nom"

    }
    catch {

        try {

            Get-ADOrganizationalUnit -Identity $ruta -ErrorAction Stop

            New-ADGroup -Name $nom -SamAccountName $nom -GroupScope Global -GroupCategory Security -Path $ruta -ErrorAction Stop

            registrar_log "INFO" "Grup creat correctament: $nom"

        }
        catch {

            registrar_log "ERR" "Error creant el grup: $nom"

        }

    }

}


function executar_script {

    crear_carpeta_logs

    crear_fitxers_logs

    registrar_log "INFO" "Inici de l'execució"

    llegir_csv

    registrar_log "INFO" "Final de l'execució"

}


executar_script