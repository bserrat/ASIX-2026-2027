Import-Module ActiveDirectory

$carpeta = ".\Empresa Musiccloud\Implementació\Scripts\Usuaris"
$fitxer = "$carpeta\usuaris.csv"
$logs = "$carpeta\logs"

function crear_carpeta_logs {

    if (!(Test-Path $logs)) {
        New-Item -ItemType Directory -Path $logs
    }

}

function registrar_log($nivell, $missatge) {

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    "$data [$nivell] $missatge" | Out-File "$logs\crear_usuaris.$($nivell.ToLower())" -Append
}