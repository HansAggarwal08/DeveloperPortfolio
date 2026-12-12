
#!/bin/bash
# Author: Hans Aggarwal
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Hans Aggarwal"
echo "Roll Number: 2601420026"
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU INFORMATION"
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

cores=$(lscpu | awk -F: '
/^Core\(s\) per socket/ {gsub(/^[ \t]+/, "", $2); c=$2}
/^Socket\(s\)/ {gsub(/^[ \t]+/, "", $2); s=$2}
END {print c*s}')
echo "Number of Cores: $cores"

echo "------------------------------------------"
echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'

echo "------------------------------------------"
echo "TOP 3 PROCESSES BY CPU USAGE"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
