#!/bin/bash

LOG="/tmp/precheck.log"

echo -e "\n=== MOUNTED FILE SYSTEM INFORMATION PRECHECKS ===" >> "$LOG"
df -h >> "$LOG"
echo -e "\n=== MOUNTED KERNEL VERSION UPTIME AND HOSTNAME PRECHECKS===" >> "$LOG"
uname -r & uptime & hostnamectl >> "$LOG"
echo -e "\n=== RUNNING PROCESSES BEFORE PATCHING ===" >> "$LOG"
ps -ef >> "$LOG"
echo -e "\n=== DNS CONFIGURATION (/etc/resolv.conf) ===" >> "$LOG"
cat /etc/resolv.conf >> "$LOG"
echo -e "\n=== FIREWALL RULES (firewall-cmd) ===" >> "$LOG"
firewall-cmd --list-all >> "$LOG" 2>&1
echo -e "\n=== SUBSCRIPTION MANAGER STATUS ===" >> "$LOG"
subscription-manager status >> "$LOG" 2>&1
echo -e "\n=== AVAILABLE PACKAGE UPDATES (yum check-update) ===" >> "$LOG"
yum check-update >> "$LOG" 2>&1
echo -e "\n=== SUBSCRIPTION MANAGER STATUS ===" >> "$LOG"
subscription-manager status >> "$LOG" 2>&1
echo -e "\n=== AVAILABLE PACKAGE UPDATES (yum check-update) ===" >> "$LOG"
yum check-update >> "$LOG" 2>&1