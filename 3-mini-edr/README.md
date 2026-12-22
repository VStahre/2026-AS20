\# Övning 3 - AV/EDR malware test i Windows



Testar Windows Defender genom att skapa en EICAR-testfil (helt ofarlig,

men känd av alla antivirus) och verifiera att skyddet upptäcker och

hanterar den.



\## Filer

\- av-test.py - kontrollerar OS, bygger EICAR-signaturen, räknar SHA-256,

&#x20; skapar testfilen och verifierar AV/EDR-responsen

\- get-telemetry.ps1 - hämtar Defender-händelser (Event ID 1116/1117)

&#x20; från Windows-loggen

\- dump.png - skärmdump som visar körningen och detektionen



\## Så kör du

&#x20;   python av-test.py

&#x20;   .\\get-telemetry.ps1



\## Resultat

\- Hotnamn: Virus:DOS/EICAR\_Test\_File (ThreatID 2147519003)

\- Åtgärd: Karantän (ActionSuccess: True)

\- Loggat som Event ID 1116 (upptäckt) och 1117 (åtgärd vidtagen)



!\[Bevis](dump.png)

