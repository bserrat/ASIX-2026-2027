param(
    [Parameter(Mandatory=$true)]
    [string[]]$usuaris,

    [string]$ruta = "OU=Usuaris,DC=musiccloud,DC=local"
)

Import-Module ActiveDirectory

foreach ($usuari in $usuaris) {

    if (!(Get-ADUser -Filter "SamAccountName -eq '$usuari'")) {
        New-ADUser -Name $usuari -SamAccountName $usuari -Path $ruta -AccountPassword (ConvertTo-SecureString "Asix1234." -AsPlainText -Force) -Enabled $true
    }
}