#!/bin/bash
# crack-hash.sh - Knäcker MD5-hashar med Hashcat
# Användning: ./crack-hash.sh [HASH_FIL] [MASK]

# Inställningar (reservvärden om inga argument ges)
HASH_FILE="${1:-my_passwords.txt}"
MASK="${2:-?d?d?d?d?d?d?d?d?d?d?d}"
HASH_TYPE="0"
ATTACK_MODE="3"

# Kontrollera att hashcat är installerat
if ! command -v hashcat &> /dev/null; then
    echo "FEL: hashcat är inte installerat!"
    exit 1
fi

# Banner
echo "=== MD5 Cracker med Hashcat ==="
echo "[*] Startar hashcat ..."

# Kör hashcat
hashcat -m "$HASH_TYPE" -a "$ATTACK_MODE" "$HASH_FILE" "$MASK" -O -w 3 --force

# Visa knäckta lösenord
echo "[!] Knäckta lösenord:"
hashcat -m "$HASH_TYPE" "$HASH_FILE" --show --force

echo "[*] Klart!"
