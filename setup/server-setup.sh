#!/bin/bash
# server-setup.sh - richtet einen Debian-Server ein, kann mehrfach laufen
# Aufruf: ./server-setup.sh   (als root)

export LC_ALL=C

PAKETE="htop ncdu zsh mtr-tiny rsync git curl openssh-client"
BENUTZER="entwickler1 entwickler2"
GRUPPE="entwickler"

if [ "$(id -u)" -ne 0 ]; then
    echo "Bitte als root starten"
    exit 1
fi

echo "=== 1. Pakete ==="
fehlend=""
for p in $PAKETE; do
    if ! dpkg -s "$p" > /dev/null 2>&1; then
        fehlend="$fehlend $p"
    fi
done
if [ -n "$fehlend" ]; then
    echo "Installiere:$fehlend"
    apt-get update -qq
    apt-get install -y $fehlend
else
    echo "Alle Pakete sind schon installiert"
fi

echo
echo "=== 2. Gruppe ==="
if getent group "$GRUPPE" > /dev/null; then
    echo "Gruppe $GRUPPE existiert schon"
else
    addgroup --quiet "$GRUPPE"
    echo "Gruppe $GRUPPE angelegt"
fi

echo
echo "=== 3. Benutzer und SSH-Schluessel ==="
for u in $BENUTZER; do
    if id "$u" > /dev/null 2>&1; then
        echo "Benutzer $u existiert schon"
    else
        adduser --quiet --disabled-password --gecos "" "$u"
        echo "Benutzer $u angelegt"
    fi
    usermod -aG "$GRUPPE" "$u"

    ssh_dir="/home/$u/.ssh"
    if [ ! -f "$ssh_dir/id_ed25519" ]; then
        install -d -m 700 -o "$u" -g "$u" "$ssh_dir"
        runuser -u "$u" -- ssh-keygen -q -t ed25519 -N "" -f "$ssh_dir/id_ed25519"
        echo "SSH-Schluessel fuer $u erzeugt"
    else
        echo "SSH-Schluessel fuer $u existiert schon"
    fi
done

echo
echo "=== Ergebnis ==="
getent group "$GRUPPE"
for u in $BENUTZER; do
    id "$u"
done