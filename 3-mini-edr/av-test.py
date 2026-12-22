import platform
import hashlib
import time

# --- Kontrollera operativsystem ---
system = platform.system()

if system == "Windows":
    print("[---] Windows upptäckt. Scriptet fortsätter..")
elif system == "Linux":
    print("[---] Linux upptäckt. Detta script är avsett för Windows.")
    exit()
elif system == "Darwin":
    print("[---] macOS upptäckt. Detta script är avsett för Windows.")
    exit()
else:
    print(f"[---] Okänt operativsystem ({system}). Avbryter.")
    exit()

# --- Bygg EICAR-signaturen i delar (så Defender inte tar själva scriptet) ---
part1 = r"X5O!P%@AP[4\PZX54(P^)7CC)7}"
part2 = r"$EICAR-STANDARD-ANTIVIRUS-TEST-"
part3 = r"FILE!$H+H*"
eicar_str = part1 + part2 + part3

# --- SHA-256 och VirusTotal-länk (spårbar indikator / IOC) ---
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256 : {sha256_hash}")
print(f"[*] VirusTotal    : https://www.virustotal.com/gui/file/{sha256_hash}")

# --- Skriv EICAR till en fil ---
filnamn = "AV-TEST-NOT-DANGEROUS.txt"
with open(filnamn, "w") as f:
    f.write(eicar_str)
print(f"[+] Fil skapad: {filnamn}")

# --- Vänta och kontrollera AV/EDR-respons ---
time.sleep(3)  # ge antivirus tid att reagera

try:
    with open(filnamn, "r") as f:
        innehåll = f.read()
    if innehåll == eicar_str:
        print("[!] Filen finns kvar - AV/EDR reagerade INTE.")
except Exception:
    print("[!!!] Filen kunde inte läsas!")
    print("[!!!] Antivirus har troligen tagit bort/karantänat filen.")
    print("[---] Din AV/EDR-lösning fungerar och skyddar mot kända signaturer.")