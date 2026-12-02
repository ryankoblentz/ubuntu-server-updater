#!/bin/bash
#Detect failures in commands connected by pipes
set -o pipefail

#Check for root privileges
if [ "$EUID" -ne 0 ]
then
	echo -e "\033[1;31mERROR: Please run this script with sudo\033[0m"
	exit 1
fi

#Authored by: Ryan Koblentz
#Created: 12/2/2026
#Last Modified: 12/2/2026
#License: MIT
# 
#AI Assistance: OpenAI ChatGPT (GPT-6)
#Used for Bash syntax guidance, code review, and troubleshooting.
#Script written and reviewed by the author.

###VARIABLE INITIALIZATION AREA###

#Create a variable to store the log file path
LOG="/var/log/serverUpdate.log"

#Print a message in the terminal and write to the log that updates are starting
echo -e "\033[1;36mStarting updates...\033[0m"
echo "Starting updates on $(date)" >> "$LOG"

#Update package lists and install available upgrades
#Send command output to both the terminal and log file
#Stop the script if either command fails
if apt-get update 2>&1 | tee -a "$LOG" && apt-get upgrade -y 2>&1 | tee -a "$LOG"
then
	echo -e "\033[1;32mUpdates completed successfully!\033[0m"
	echo "Updates completed successfully on $(date)" >> "$LOG"
else
	echo -e "\033[1;31mERROR: Updates failed!\033[0m"
	echo "Updates failed at $(date)" >> "$LOG"
	exit 1
fi

#Remove downloaded package files to free disk space
echo -e "\033[1;36mStarting cleanup...\033[0m"

if apt-get clean
then
	echo -e "\033[1;32mPackage cleanup successful!\033[0m"
	echo "Cleanup completed on $(date)" >> "$LOG"
else
	echo -e "\033[1;31mERROR: Package cleanup failed!\033[0m"
	echo "Cleanup failed on $(date)" >> "$LOG"
	exit 1
fi

#Ubuntu creates this file when a restart is required
#Only reboot the server if the file exists
if [ -f /var/run/reboot-required ]
then
	echo -e "\033[1;33mReboot required! Restarting server...\033[0m"
	echo "Reboot requested on $(date)" >> "$LOG"

	#Attempt reboot and check for failure
	if ! reboot
	then
		echo -e "\033[1;31mERROR: Reboot failed!\033[0m"
		echo "Reboot failed on $(date)" >> "$LOG"
		exit 1
	fi
else
	echo -e "\033[1;32mNo reboot required!\033[0m"
	echo "No reboot required on $(date)" >> "$LOG"
fi
