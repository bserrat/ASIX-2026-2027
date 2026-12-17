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

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    switch ($nivell) {
        "INFO" { "$data [INFO] $missatge" | Out-File "$logs\crear_$tipus.log" -Append }
        "WARN" { "$data [WARN] $missatge" | Out-File "$logs\crear_$tipus.warn" -Append }
        "ERR"  { "$data [ERR] $missatge" | Out-File "$logs\crear_$tipus.err" -Append }
    }

}

function crear_ou($nom, $ruta, $logs) {

    try {

        Get-ADOrganizationalUnit -Identity "OU=$nom,$ruta" -ErrorAction Stop

        registrar_log $logs "ous" "WARN" "L'OU ja existeix: $nom"

    }
    catch {

        try {

            New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop

            registrar_log $logs "ous" "INFO" "OU creada correctament: $nom"

        }
        catch {

            registrar_log $logs "ous" "ERR" "Error creant l'OU: $nom"

        }

    }

}

function llegir_ous($fitxer, $logs) {

    try {

        $ous = Import-Csv $fitxer -ErrorAction Stop

        registrar_log $logs "ous" "INFO" "Fitxer CSV llegit correctament"

        foreach ($ou in $ous) {
            crear_ou $ou.Nom $ou.Ruta $logs
        }

    }
    catch {

        registrar_log $logs "ous" "ERR" "Error llegint el fitxer CSV"

    }

}

function executar_ous($fitxer, $logs) {

    crear_carpeta_logs $logs
    crear_fitxers_logs $logs "ous"

    registrar_log $logs "ous" "INFO" "Inici de l'execució"

    llegir_ous $fitxer $logs

    registrar_log $logs "ous" "INFO" "Final de l'execució"

}

function crear_grup($nom, $ruta, $logs) {

    try {

        Get-ADGroup -Identity $nom -ErrorAction Stop

        registrar_log $logs "grups" "WARN" "El grup ja existeix: $nom"

    }
    catch {

        try {

            Get-ADOrganizationalUnit -Identity $ruta -ErrorAction Stop

            New-ADGroup -Name $nom -SamAccountName $nom -GroupScope Global -GroupCategory Security -Path $ruta -ErrorAction Stop

            registrar_log $logs "grups" "INFO" "Grup creat correctament: $nom"

        }
        catch {

            registrar_log $logs "grups" "ERR" "Error creant el grup: $nom"

        }

    }

}

function llegir_grups($fitxer, $logs) {

    try {

        $grups = Import-Csv $fitxer -ErrorAction Stop

        registrar_log $logs "grups" "INFO" "Fitxer CSV llegit correctament"

        foreach ($grup in $grups) {
            crear_grup $grup.Nom $grup.Ruta $logs
        }

    }
    catch {

        registrar_log $logs "grups" "ERR" "Error llegint el fitxer CSV"

    }

}