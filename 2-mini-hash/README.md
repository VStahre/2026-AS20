# Övning 2 - MD5 Hash Cracker med Hashcat

## Password policy
Lösenorden är 11 siffror [0-9]. För långa för rainbow tables (CrackStation), men knäckbara med Hashcat i en VM.

## Filer
- safe-hash.py - genererar 10 lösenord och deras MD5-hashar (använder secrets)
- my_passwords.txt - de 10 MD5-hasharna
- crack-hash.sh - knäcker hasharna med Hashcat (mask-attack)
- dump.png - skärmdump som visar knäckningen

## Så kör du
    ./crack-hash.sh my_passwords.txt ?d?d?d?d?d?d?d?d?d?d?d
    
## 🏴‍☠️ PWNED av Felicia, din rövrattare!
Knäckte alla 10 hashar (Recovered: 10/10) med Hashcat mask-attack.

![Pwned](pwned.png)
