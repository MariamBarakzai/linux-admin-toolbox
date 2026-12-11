# Spickzettel: Linux-Befehle

## Web: curl und wget

| Befehl | Wirkung |
|---|---|
| `curl URL` | Seite auf dem Bildschirm ausgeben |
| `curl -O URL` | Datei unter ihrem Namen speichern |
| `curl -I URL` | nur die Header (Content-Type, Last-Modified) |
| `curl -s URL` | stiller Modus, ohne Fortschrittsanzeige |
| `curl -L URL` | Weiterleitungen folgen |
| `curl -w "%{http_code}" -o /dev/null -s URL` | nur den Statuscode ausgeben |
| `wget URL` | Datei laden |
| `wget -c URL` | abgebrochenen Download fortsetzen |
| `wget --limit-rate=5k URL` | Geschwindigkeit begrenzen |
| `wget -r -l 1 -k -p URL` | Seite offline spiegeln (Tiefe 1, Links umschreiben, Bilder) |

## Archive: tar, gzip, zip

| Befehl | Wirkung |
|---|---|
| `tar -czf a.tar.gz ordner` | Ordner packen und komprimieren |
| `tar -xzf a.tar.gz` | auspacken |
| `tar -tzf a.tar.gz` | Inhalt anzeigen, ohne auszupacken |
| `gzip datei` und `gunzip datei.gz` | einzelne Datei komprimieren und entpacken |
| `zip -r a.zip ordner` und `unzip a.zip` | ZIP packen und entpacken |

## Prozesse

| Befehl | Wirkung |
|---|---|
| `ps aux` | alle Prozesse |
| `ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu` | Prozesse nach CPU sortiert |
| `top` und `htop` | Prozesse live ansehen |
| `kill PID` und `kill -9 PID` | Prozess beenden, notfalls erzwingen |
| `pkill name` | Prozesse nach Namen beenden |
| `nice -n 10 befehl` und `renice 10 -p PID` | Priorität beim Start und später ändern |

## System

| Befehl | Wirkung |
|---|---|
| `df -h` | Platz auf den Festplatten |
| `du -sh *` | Größe von Dateien und Ordnern |
| `free -h` | Arbeitsspeicher |
| `uptime` | Laufzeit und Last |
| `ncdu` | Platzverbrauch interaktiv durchsuchen |

## Software mit apt

| Befehl | Wirkung |
|---|---|
| `apt-get update` | Paketlisten aktualisieren |
| `apt-get install Paket` | installieren |
| `apt-get remove Paket` | entfernen |
| `apt-get dist-upgrade` | System auf den neuesten Stand bringen |
| `apt-cache search Wort` | Pakete suchen |
| `dpkg -s Paket` | prüfen, ob installiert |

## Benutzer und Gruppen

| Befehl | Wirkung |
|---|---|
| `adduser name` | Benutzer anlegen |
| `addgroup name` | Gruppe anlegen |
| `usermod -aG gruppe name` | Benutzer zu einer Gruppe hinzufügen |
| `id name` | Benutzer-ID und Gruppen anzeigen |
| `deluser --remove-home name` | Benutzer samt Home löschen |

## Rechte und Dateien

| Befehl | Wirkung |
|---|---|
| `ls -l` | Dateien mit Rechten |
| `chmod +x datei` | ausführbar machen |
| `chmod 700 ordner` | nur der Besitzer darf alles |
| `chown benutzer:gruppe datei` | Besitzer ändern |

## SSH und Kopieren

| Befehl | Wirkung |
|---|---|
| `ssh benutzer@host` | auf einem anderen Rechner anmelden |
| `scp datei benutzer@host:pfad` | Datei kopieren |
| `rsync -az datei benutzer@host:pfad` | Datei kopieren, nur Unterschiede übertragen |
| `ssh-keygen -t ed25519` | Schlüsselpaar erzeugen |

## Text durchsuchen

| Befehl | Wirkung |
|---|---|
| `grep wort datei` | Zeilen mit dem Wort ausgeben |
| `grep -c wort datei` | Treffer zählen |
| `befehl \| grep wort` | Ausgabe eines Befehls filtern |
| `sort`, `head -n 5`, `wc -l`, `cut -d' ' -f1` | sortieren, Anfang, Zeilen zählen, Spalte ausschneiden |