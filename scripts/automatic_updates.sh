
#!/bin/bash

LOGFILE="/var/log/system_update.log"
ERRORFILE="/var/log/system_update_errors.log"

# Colors
GREEN="\033[0;32m"
RED="\033[0;31m"
YELLOW="\033[1;33m"
BLUE="\033[0;34m"
RESET="\033[0m"

# Use printf instead of echo -e for portability
printf "${BLUE}=== System Update Started: $(date) ===${RESET}\n" | tee -a $LOGFILE

# Pre-checks
printf "${YELLOW}Disk usage:${RESET}\n" | tee -a $LOGFILE
df -h | tee -a $LOGFILE

# Update
printf "${BLUE}Updating package lists...${RESET}\n"
apt-get update >> $LOGFILE 2>&1

printf "${BLUE}Upgrading packages...${RESET}\n"
apt-get -y upgrade >> $LOGFILE 2>&1

# Cleanup
printf "${BLUE}Cleaning up...${RESET}\n"
apt-get autoremove -y >> $LOGFILE 2>&1
apt-get clean >> $LOGFILE 2>&1

# Extract errors
grep -Ei "error|failed|Err|E:" $LOGFILE > $ERRORFILE

# Summary
printf "${YELLOW}=== Summary ===${RESET}\n"
printf "${GREEN}Packages upgraded:${RESET}\n"
grep -E 'upgraded|installed|removed' $LOGFILE | tail -n 10

printf "${YELLOW}Errors encountered:${RESET}\n"
if [ -s $ERRORFILE ]; then
    printf "${RED}Errors found!${RESET}\n"
    cat $ERRORFILE
else
    printf "${GREEN}No errors detected.${RESET}\n"
fi

