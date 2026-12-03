$carpeta = ".\Unitats_Organitzatives"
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

function registrar_log($nivell, $missatge) {

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    switch ($nivell) {
        "INFO" { "$data [INFO] $missatge" | Out-File "$logs\crear_ous.log" -Append }
        "WARN" { "$data [WARN] $missatge" | Out-File "$logs\crear_ous.warn" -Append }
        "ERR"  { "$data [ERR] $missatge" | Out-File "$logs\crear_ous.err" -Append }
    }

}

function llegir_csv {

    try {

        $ous = Import-Csv $fitxer -ErrorAction Stop

        registrar_log "INFO" "Fitxer CSV llegit correctament"

        foreach ($ou in $ous) {

            $nom = $ou.Nom
            $ruta = $ou.Ruta

            crear_ou $nom $ruta

        }

    }
    catch {

        registrar_log "ERR" "Error llegint el fitxer CSV"

    }

}

function crear_ou($nom, $ruta) {

    try {

        Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop

        registrar_log "WARN" "L'OU ja existeix: $nom"

    }
    catch {

        try {

            New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop

            registrar_log "INFO" "OU creada correctament: $nom"

        }
        catch {

            registrar_log "ERR" "Error creant l'OU: $nom"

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