#!/bin/bash

# ==============================
# 🔴 COMPULSORY: EDIT THESE
# ==============================

YOUR_IP="10.119.219.215"
YOUR_NETWORK="10.119.219.215/24"

# ==============================
# OUTPUT DIRECTORY
# ==============================

OUTPUT_DIR="/home/madhu"

# ==============================
# CLEAN OLD FILES
# ==============================

rm -f $OUTPUT_DIR/nmap_output.txt
rm -f $OUTPUT_DIR/netdiscover_output.txt
rm -f $OUTPUT_DIR/masscan_output.txt

# ==============================
# START SCANNING
# ==============================

echo "[+] Running Nmap Scan..."
nmap -sV $YOUR_IP -oN $OUTPUT_DIR/nmap_output.txt

echo "[+] Running Netdiscover..."
sudo netdiscover -r $YOUR_NETWORK -P -c 5 | sed 's/\x1b\[[0-9;]*[a-zA-Z]//g' > $OUTPUT_DIR/netdiscover_output.txt

echo "[+] Running Masscan..."
sudo masscan $YOUR_NETWORK -p1-100 --rate=100 -oL $OUTPUT_DIR/masscan_output.txt

# ==============================
# FORMAT OUTPUT (PROFESSIONAL)
# ==============================

WEBPAGE="/var/www/html/index.html"

echo "<html><head><title>Network Scan Dashboard</title>" > $WEBPAGE
echo "<meta http-equiv='refresh' content='600'>" >> $WEBPAGE

# Simple styling
echo "<style>
body { font-family: Arial; background-color: #0f172a; color: #e2e8f0; }
h1 { color: #38bdf8; }
h2 { color: #22c55e; }
pre { background-color: #020617; padding: 10px; border-radius: 5px; overflow-x: auto; }
.container { margin: 20px; }
</style></head><body>" >> $WEBPAGE

echo "<div class='container'>" >> $WEBPAGE

echo "<h1>🔐 Automated Network Scan Dashboard</h1>" >> $WEBPAGE
echo "<p><b>Last Updated:</b> $(date)</p>" >> $WEBPAGE

# Nmap Section
echo "<h2>📡 Nmap Scan Results</h2><pre>" >> $WEBPAGE
cat $OUTPUT_DIR/nmap_output.txt >> $WEBPAGE
echo "</pre>" >> $WEBPAGE

# Netdiscover Section
echo "<h2>🖥️ Network Devices (Netdiscover)</h2><pre>" >> $WEBPAGE
cat $OUTPUT_DIR/netdiscover_output.txt >> $WEBPAGE
echo "</pre>" >> $WEBPAGE

# Masscan Section
echo "<h2>⚡ Masscan Fast Scan</h2><pre>" >> $WEBPAGE
cat $OUTPUT_DIR/masscan_output.txt >> $WEBPAGE
echo "</pre>" >> $WEBPAGE

echo "</div></body></html>" >> $WEBPAGE

# ==============================
# DONE
# ==============================

echo "[✔] Scan Completed & Dashboard Updated!"
