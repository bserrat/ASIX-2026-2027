param(
    [Parameter(Mandatory=$true)]
    [string[]]$usuaris,

    [string]$ruta = "OU=Usuaris,DC=musiccloud,DC=local"
)

Import-Module ActiveDirectory

function crear_usuari($usuari) {

    if (!(Get-ADUser -Filter "SamAccountName -eq '$usuari'")) {
        New-ADUser -Name $usuari -SamAccountName $usuari -Path $ruta -AccountPassword (ConvertTo-SecureString "Patata123" -AsPlainText -Force) -Enabled $true
    }
}

foreach ($usuari in $usuaris) {
    crear_usuari $usuari
}