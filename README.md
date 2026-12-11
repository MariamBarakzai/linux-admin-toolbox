# Linux Admin Toolbox

Eine Sammlung von Bash-Skripten für Debian-Server. Jedes Skript löst eine typische Admin-Aufgabe mit Standardwerkzeugen: `curl`, `tar`, `ps`, `apt-get`, `ssh`. Dazu gibt es einen [Spickzettel](cheatsheet.md) mit den wichtigsten Befehlen.

| Ordner | Skript | Aufgabe |
|---|---|---|
| `web/` | `webcheck.sh` | Prüft eine Liste von Webseiten und zeigt Status, Typ, Größe und Antwortzeit |
| `backup/` | `backup.sh` | Sichert einen Ordner als `tar.gz` mit Datum, räumt alte Sicherungen auf, kopiert optional per `rsync` |
| `system/` | `sysreport.sh` | Fasst Speicher, Festplatten, Last und die größten Prozesse zusammen und warnt bei vollen Platten |
| `setup/` | `server-setup.sh` | Installiert Pakete, legt Gruppe, Benutzer und SSH-Schlüssel an, kann mehrfach laufen |

## Website-Check

```
./webcheck.sh urls.txt
```
```
AUSGABE_EINFUEGEN
```
Die Adressen stehen in `web/urls.txt`. Das Skript endet mit Exit-Code 1, wenn mindestens eine Seite nicht erreichbar ist.

## Backup

```
./backup.sh ~/testdaten ~/backups 3
```
```
AUSGABE_EINFUEGEN
```
Es bleiben die letzten drei Sicherungen. Das Archiv wird nach dem Packen geprüft. Schlägt `tar` fehl, wird die halbe Datei gelöscht.

## Systembericht

```
./sysreport.sh 80
```
```
AUSGABE_EINFUEGEN
```
Die Zahl ist die Warnschwelle in Prozent. Als zweiter Parameter kann eine Datei angegeben werden, in die der Bericht zusätzlich geschrieben wird.

## Server-Setup

```
./server-setup.sh
```
```
AUSGABE_EINFUEGEN
```
Ein zweiter Lauf ändert nichts mehr und meldet nur noch, was schon vorhanden ist.

## Einrichtung

Auf einem Debian-Server als `root`:
```
apt-get install -y git curl
git clone https://github.com/MariamBarakzai/linux-admin-toolbox.git
cd linux-admin-toolbox
```
Die Skripte sind ausführbar. Falls nicht, hilft `chmod +x */*.sh`.

## Entscheidungen

- Alle Skripte setzen `LC_ALL=C`, damit Dezimalzahlen überall gleich geschrieben werden.
- Eingaben werden geprüft, bevor etwas passiert (fehlende Ordner, ungültige Zahlen).
- Skripte beenden sich mit einem Exit-Code, damit andere Programme den Erfolg auswerten können.
- Das Setup-Skript ist idempotent und legt nichts doppelt an.
- `.gitattributes` erzwingt Linux-Zeilenenden für `.sh`-Dateien, damit sie auch bei Entwicklung unter Windows laufen.

## Autorin

Mariam Barakzai, Informatik an der HTL