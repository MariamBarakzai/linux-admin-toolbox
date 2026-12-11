#!/bin/bash
# sysreport.sh - fasst den Zustand des Servers zusammen
# Aufruf: ./sysreport.sh [SCHWELLE_PROZENT] [AUSGABEDATEI]

export LC_ALL=C

SCHWELLE="${1:-80}"
AUSGABE="${2:-}"

bericht() {
    echo "=== Systembericht fuer $(hostname) ==="
    echo "Zeit:     $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Laufzeit: $(uptime -p)"
    echo "Last:     $(cut -d' ' -f1-3 /proc/loadavg)  (1/5/15 Minuten)"
    echo
    echo "--- Speicher ---"
    free -h
    echo
    echo "--- Festplatten ---"
    df -h -x tmpfs -x devtmpfs
    echo
    echo "--- Top 5 Prozesse nach CPU ---"
    ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6
    echo
    echo "--- Top 5 Prozesse nach Speicher ---"
    ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -n 6
    echo
    echo "--- Angemeldete Benutzer ---"
    who
    echo
    echo "--- Warnungen ---"
    warnung=0
    while read -r fs groesse benutzt frei prozent mount; do
        wert="${prozent%\%}"
        case "$wert" in
            ''|*[!0-9]*) continue ;;
        esac
        if [ "$wert" -ge "$SCHWELLE" ]; then
            echo "WARNUNG: $mount ist zu $prozent voll"
            warnung=1
        fi
    done < <(df -P -x tmpfs -x devtmpfs | tail -n +2)
    if [ "$warnung" -eq 0 ]; then
        echo "Keine Warnungen (Schwelle $SCHWELLE%)"
    fi
}

if [ -n "$AUSGABE" ]; then
    bericht | tee "$AUSGABE"
    echo
    echo "Bericht gespeichert in $AUSGABE"
else
    bericht
fi