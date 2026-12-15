#!/bin/bash
echo "================"
echo " SYSTEM - LINUX"
echo "================"
echo ""

echo "--- Aktuell användare ---"
echo "$USER"
echo "--- Användare med aktivt shell ---"
cat /etc/passwd | grep "sh$"
echo ""

echo "--- System och kernel ---"
uname -a
cat /etc/os-release | grep "PRETTY_NAME"
sudo -V 2>/dev/null | grep "Sudo ver"
echo ""

echo " --- Hårdvara ---"
lscpu | grep "Model name"
free -h
df -h /
echo ""

echo "--- Nätverk ---"
ip addr | grep "inet "
ip route | grep "default"
ss -tuln
echo ""

echo "--- Processer ---"
ps aux --sort=-%cpu | head -n 10
echo ""

echo "--- Aktiva tjänster ---"
systemctl list-units --type=service --state=running --no-pager --no-legend
echo ""

echo "--- Schemalagda jobb (cron) ---"
cat /etc/crontab | grep -v "^#"
echo ""

echo "--- Inloggade användare ---"
who
echo ""

echo "--- PATH ---"
echo "$PATH"
echo ""

echo "--- SUID-filer ---"
find / -perm -4000 -type f 2>/dev/null
echo ""



