# 🔐 Automated Port Scanner

## 📌 Project Overview

This project is an automated network scanning solution developed using Bash scripting. It integrates multiple cybersecurity tools such as Nmap, Netdiscover, and Masscan to identify active devices, detect open ports, and analyze running services within a network.

The scan results are dynamically displayed on a web dashboard hosted using Apache2 and are automatically updated at regular intervals using cron jobs.

---

## 🎯 Key Features

* 🔍 Network device discovery using Netdiscover
* 📡 Port scanning and service detection using Nmap
* ⚡ High-speed scanning using Masscan
* 🌐 Web-based dashboard using Apache2
* ⏱️ Automated execution every 10 minutes using Cron
* 🧹 Clean and formatted output for better readability

---

## 🛠️ Technologies Used

* Bash Scripting
* Nmap
* Netdiscover
* Masscan
* Apache2 Web Server
* Cron Jobs

---

## ⚙️ Installation & Setup

### Step 1: Install required tools

```bash
sudo apt update
sudo apt install nmap netdiscover masscan apache2 -y
```

### Step 2: Start Apache Server

```bash
sudo systemctl start apache2
```

---

## 🚀 Usage

### Run the script

```bash
sudo ./scan.sh
```

### Access the dashboard

```
http://localhost
```

---

## 🔄 Automation

Set up cron job for automatic scanning every 10 minutes:

```bash
crontab -e
```

Add the following line:

```bash
*/10 * * * * /home/madhu/scan.sh
```

---

## 📊 Output Details

The system generates and displays:

* **Nmap Output** → Open ports and service details
* **Netdiscover Output** → Active devices in the network
* **Masscan Output** → Fast port scan results

All outputs are displayed on a web dashboard with a timestamp.

---

## ⚠️ Challenges & Solutions

* Fixed permission issues between root and user
* Resolved continuous Netdiscover output using passive mode
* Removed unwanted terminal characters using sed
* Standardized file naming for clean output
* Fixed Git configuration and repository errors

---

## 🎓 Learning Outcomes

* Practical understanding of network scanning tools
* Hands-on experience with Bash scripting
* Automation using cron jobs
* Integration of backend scripts with web interface

---

## 🏁 Conclusion

This project demonstrates a basic automated network monitoring system that provides real-time visibility of network activity. It simulates a lightweight Security Operations Center (SOC) monitoring solution.

---

## 👨‍💻 Author

**G Madhu**
