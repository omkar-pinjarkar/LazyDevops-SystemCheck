#!/bin/bash
GREEN='\033[0;32m'
NC='\033[0m' # No Color


while true; do
  clear
  echo "==============================="
  echo " LazyDevOps System Monitor "
  echo "==============================="
  echo "1. Check Disk Usage"
  echo "2. Check Memory Usage"
  echo "3. Check System Uptime"
  echo "4. Show Current Users"
  echo "5. Save All Info to Log"
  echo "6. Exit"
  echo "-------------------------------"
  read -p "Choose an option [1-6]: " choice

  case $choice in
    1)
      echo "Disk Usage:"
      df -h
      ;;
    2)
      echo "Memory Usage:"
      free -h
      ;;
    3)
      echo "System Uptime:"
      uptime
      ;;
    4)
      echo "Current Users:"
      who
      ;;
    5)
      #echo "--- Logging System Info ---"
      echo -e "${GREEN}System Monitoring Menu${NC}"

      {
        echo "Disk Usage:"; df -h
        echo ""
        echo "Memory Usage:"; free -h
        echo ""
        echo "System Uptime:"; uptime
        echo ""
        echo "Current Users:"; who
        echo "Logged at: $(date)"
        echo "----------------------------"
      } >> systemlog.txt
      echo "Info logged to systemlog.txt"
      ;;
    6)
      echo "Exiting..."
      exit 0
      ;;
    7)
    echo "Showing network information..."
    ifconfig >> systemlog.txt 2>/dev/null || ip a >> systemlog.txt
    echo "Info logged to systemlog.txt"
    ;;

    *)
      echo "Invalid option. Please choose 1-6."
      ;;
  esac

  echo ""
  read -p "Press Enter to continue..."
done
