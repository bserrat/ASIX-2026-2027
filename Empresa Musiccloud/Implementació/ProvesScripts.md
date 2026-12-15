# Proves dels scripts

## 1. Script7.ps1 – Creació de múltiples OUs

Aquest script permet crear diverses unitats organitzatives indicant els noms quan executem l'script. La ruta és opcional i, si no s'indica, les OUs es creen dins de MusicCloud.

Abans de crear cada OU, comprova si ja existeix. Si existeix, no la torna a crear.

### Execució

```powershell
C:\Compartida\script7.ps1 -noms "Usuaris","Equips","Grups"
```

També podem indicar una ruta diferent:

```powershell
C:\Compartida\script7.ps1 -noms "Administracio","Comercial","Desenvolupament","Sistemes","Direccio" -ruta "OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local"
```

### Comprovació

```powershell
Get-ADOrganizationalUnit -Filter * | Select-Object Name, DistinguishedName
```

He comprovat que les unitats organitzatives s'han creat dins de la ruta indicada i que, si torno a executar l'script, no es creen duplicades.

---

## 2. Script7funcions.ps1 – Creació de múltiples OUs amb funcions

Aquest script permet crear diverses unitats organitzatives utilitzant funcions. Comprova si cada OU existeix abans de crear-la.

### Execució

```powershell
. C:\Compartida\script7funcions.ps1

CrearOUs @("Administracio","Comercial","Desenvolupament","Sistemes","Direccio") "OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local"
```

### Comprovació

```powershell
Get-ADOrganizationalUnit -Filter * -SearchBase "OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name
```

He comprovat que apareixen les cinc unitats organitzatives i que no es creen duplicades si torno a executar la funció.

---

## 3. Scriptgrups.ps1 – Creació de grups

Aquest script permet crear grups de seguretat globals dins d'una unitat organitzativa. Abans de crear-los, comprova que la OU existeixi i que els grups no estiguin creats anteriorment.

### Execució

```powershell
. C:\Compartida\scriptgrups.ps1

GestionarGrups @("GG_Administracio","GG_Comercial","GG_Desenvolupament","GG_Sistemes","GG_Direccio") "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local"
```

### Comprovació

```powershell
Get-ADGroup -Filter * -SearchBase "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name
```

He comprovat que apareixen els cinc grups amb el prefix GG\_ dins de la OU Grups.

---


## Script 4 – Crear OU amb fitxers i funcions

### Prova 1: Crear les unitats organitzatives

Executem el script des de la carpeta `Scripts`:

```powershell
& ".\Unitats Organitzatives\crearOUambfitxers.ps1"
```

Comprovem que les unitats organitzatives del fitxer `ous.csv` s'han creat correctament al domini `musiccloud.local`.

**Resultat esperat:** Les OU es creen correctament i es registra el resultat al fitxer `crear_ous.log`.

### Prova 2: Comprovar les OU existents

Tornem a executar el mateix script sense eliminar les OU creades anteriorment.

**Resultat esperat:** L'script detecta que les OU ja existeixen i registra un avís al fitxer `crear_ous.warn`.

### Prova 3: Comprovar els errors

Modifiquem temporalment una ruta del fitxer `ous.csv` perquè sigui incorrecta i tornem a executar l'script.

**Resultat esperat:** L'script no pot crear l'OU i registra l'error al fitxer `crear_ous.err`.

### Prova 4: Comprovar els fitxers de logs

Entrem a la carpeta `logs` i comprovem que s'han creat els tres fitxers:

- `crear_ous.log` – Registra les operacions correctes (INFO).
- `crear_ous.warn` – Registra les OU que ja existeixen (WARN).
- `crear_ous.err` – Registra els errors (ERR).

Comprovem que els registres inclouen la data, l'hora i el nivell del missatge.

---

## Script 5 – Crear grups amb fitxers i funcions

### Prova 1: Crear els grups

Executem el script des de la carpeta `ASIX-2026-2027`:

```powershell
& ".\Empresa Musiccloud\Implementació\Scripts\Grups\crearGrupsfitxers.ps1"
```

Comprovem que els grups del fitxer `grups.csv` s'han creat correctament dins de l'OU corresponent del domini `musiccloud.local`.

**Resultat esperat:** Els grups es creen correctament i es registra el resultat al fitxer `crear_grups.log`.

### Prova 2: Comprovar els grups existents

Tornem a executar el mateix script sense eliminar els grups creats anteriorment.

**Resultat esperat:** L'script detecta que els grups ja existeixen i registra un avís al fitxer `crear_grups.warn`.

### Prova 3: Comprovar els errors

Modifiquem temporalment una ruta del fitxer `grups.csv` perquè sigui incorrecta i tornem a executar l'script.

**Resultat esperat:** L'script no pot crear el grup i registra l'error al fitxer `crear_grups.err`.

### Prova 4: Comprovar els fitxers de logs

Entrem a la carpeta `logs` i comprovem que s'han creat els tres fitxers:

- `crear_grups.log` – Registra les operacions correctes (INFO).
- `crear_grups.warn` – Registra els grups que ja existeixen (WARN).
- `crear_grups.err` – Registra els errors (ERR).

Comprovem que els registres inclouen la data, l'hora i el nivell del missatge.