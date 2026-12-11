#!/bin/bash
# backup.sh - sichert einen Ordner als tar.gz mit Datum im Namen
# Aufruf: ./backup.sh QUELLE ZIEL [ANZAHL] [BENUTZER@HOST:PFAD]

export LC_ALL=C

QUELLE="${1:-}"
ZIEL="${2:-}"
BEHALTEN="${3:-7}"
REMOTE="${4:-}"

if [ -z "$QUELLE" ] || [ -z "$ZIEL" ]; then
    echo "Aufruf: $0 QUELLE ZIEL [ANZAHL] [BENUTZER@HOST:PFAD]"
    exit 2
fi

if [ ! -d "$QUELLE" ]; then
    echo "Quellordner $QUELLE nicht gefunden"
    exit 2
fi

case "$BEHALTEN" in
    ''|*[!0-9]*|0)
        echo "ANZAHL muss eine ganze Zahl ab 1 sein"
        exit 2
        ;;
esac

mkdir -p "$ZIEL"

QUELLE_ABS=$(realpath "$QUELLE")
ZIEL_ABS=$(realpath "$ZIEL")
NAME=$(basename "$QUELLE_ABS")
ELTERN=$(dirname "$QUELLE_ABS")
STEMPEL=$(date +%Y-%m-%d_%H-%M-%S)
DATEI="$ZIEL_ABS/${NAME}_${STEMPEL}.tar.gz"

echo "Sichere $QUELLE_ABS nach $DATEI"
if ! tar -czf "$DATEI" -C "$ELTERN" "$NAME"; then
    echo "FEHLER: tar ist fehlgeschlagen"
    rm -f "$DATEI"
    exit 1
fi

# Archiv pruefen: kann es gelesen werden?
if ! tar -tzf "$DATEI" > /dev/null; then
    echo "FEHLER: Archiv ist beschaedigt"
    rm -f "$DATEI"
    exit 1
fi
echo "Groesse: $(du -h "$DATEI" | cut -f1), Eintraege im Archiv: $(tar -tzf "$DATEI" | wc -l)"

# Aelteste Sicherungen loeschen, die letzten ANZAHL bleiben
ls -1 "$ZIEL_ABS"/"${NAME}"_*.tar.gz 2>/dev/null | sort | head -n "-$BEHALTEN" | while read -r alt; do
    rm -f "$alt"
    echo "Alte Sicherung geloescht: $(basename "$alt")"
done

# Optional: Kopie auf einen anderen Rechner
if [ -n "$REMOTE" ]; then
    echo "Kopiere nach $REMOTE"
    if rsync -az "$DATEI" "$REMOTE"; then
        echo "Remote-Kopie erfolgreich"
    else
        echo "FEHLER: rsync fehlgeschlagen"
        exit 1
    fi
fi

echo "Backup fertig"