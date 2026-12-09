#!/bin/bash
# webcheck.sh - prueft Webseiten mit curl
# Aufruf: ./webcheck.sh urls.txt

export LC_ALL=C
DATEI="${1:-urls.txt}"

if [ ! -f "$DATEI" ]; then
    echo "Datei $DATEI nicht gefunden"
    exit 2
fi

printf "%-42s %-6s %-26s %9s %7s  %s\n" "URL" "Status" "Content-Type" "Bytes" "Zeit" "Ergebnis"
echo "------------------------------------------------------------------------------------------------------"

fehler=0

while read -r url; do
    # Leere Zeilen und Kommentare ueberspringen
    [ -z "$url" ] && continue
    case "$url" in \#*) continue ;; esac

    ergebnis=$(curl -s -L -o /dev/null --max-time 10 \
        -w "%{http_code}|%{content_type}|%{size_download}|%{time_total}" "$url")
    rc=$?

    IFS='|' read -r code typ bytes zeit <<< "$ergebnis"

    if [ "$rc" -ne 0 ] || [ "${code:0:1}" != "2" ]; then
        status="FEHLER"
        fehler=$((fehler + 1))
    else
        status="OK"
    fi

    printf "%-42s %-6s %-26s %9s %6.2fs  %s\n" \
        "${url:0:42}" "$code" "${typ:0:26}" "$bytes" "$zeit" "$status"
done < "$DATEI"

echo
if [ "$fehler" -eq 0 ]; then
    echo "Alle Seiten in Ordnung"
else
    echo "$fehler Seite(n) mit Fehler"
    exit 1
fi