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

function registrar_log($nivell, $missatge) {

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    switch ($nivell) {
        "INFO" { "$data [INFO] $missatge" | Out-File "$logs\crear_usuaris.log" -Append }
        "WARN" { "$data [WARN] $missatge" | Out-File "$logs\crear_usuaris.warn" -Append }
        "ERR"  { "$data [ERR] $missatge" | Out-File "$logs\crear_usuaris.err" -Append }
    }

}

function llegir_csv {

    try {

        $usuaris = Import-Csv $fitxer -ErrorAction Stop

        registrar_log "INFO" "Fitxer CSV llegit correctament"

        foreach ($usuari in $usuaris) {

            $nom = $usuari.Nom
            $cognom = $usuari.Cognom
            $nom_usuari = $usuari.Usuari
            $contrasenya = $usuari.Contrasenya
            $ruta = $usuari.Ruta

            crear_usuari $nom $cognom $nom_usuari $contrasenya $ruta

        }

    }
    catch {

        registrar_log "ERR" "Error llegint el fitxer CSV"

    }

}

function crear_usuari($nom, $cognom, $nom_usuari, $contrasenya, $ruta) {

    try {

        Get-ADUser -Identity $nom_usuari -ErrorAction Stop

        registrar_log "WARN" "L'usuari ja existeix: $nom_usuari"

    }
    catch {

        try {

            Get-ADOrganizationalUnit -Identity $ruta -ErrorAction Stop

            $contrasenya_segura = ConvertTo-SecureString $contrasenya -AsPlainText -Force

            New-ADUser -Name "$nom $cognom" `
                -GivenName $nom `
                -Surname $cognom `
                -SamAccountName $nom_usuari `
                -UserPrincipalName "$nom_usuari@musiccloud.local" `
                -Path $ruta `
                -AccountPassword $contrasenya_segura `
                -Enabled $true `
                -ChangePasswordAtLogon $true `
                -ErrorAction Stop

            registrar_log "INFO" "Usuari creat correctament: $nom_usuari"

        }
        catch {

            registrar_log "ERR" "Error creant l'usuari: $nom_usuari"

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