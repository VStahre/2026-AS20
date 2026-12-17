# Mina script från AS20 på Frans

## script.sh – Linux recon
Ett Bash-script som samlar in systeminformation från en Linux-maskin.
Det täcker användare, system och kernel, hårdvara, nätverk, processer,
tjänster, cron-jobb, inloggade användare, PATH och SUID-filer.

## Så kör du scriptet
    chmod +x script.sh
    ./script.sh

Spara resultatet till fil:

    ./script.sh > data.txt

## Test på Metasploitable 2
Fyra kommandon fungerade inte på det äldre systemet:
os-release, lscpu, free -h och systemctl.

## Skärmdump
![Skärmdump](dump.png)

## AI-stöd
Scriptet togs fram med stöd av Claude (AI) och har granskats av mig.
