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