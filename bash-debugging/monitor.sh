#!/bin/bash

# Bug 1: No error handling or logging setup
# Bug 2: No configuration file or environment variables

# Bug 3: Hardcoded thresholds without flexibility
CPU_THRESHOLD=80
MEMORY_THRESHOLD=85
DISK_THRESHOLD=90

# Bug 4: No validation of monitoring tools availability
check_cpu() {
    # Bug 5: Unreliable CPU measurement method
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1}')
    
    # Bug 6: No validation that CPU_USAGE is a number
    if [ $CPU_USAGE -gt $CPU_THRESHOLD ]; then
        echo "HIGH CPU: $CPU_USAGE%"
        # Bug 7: No rate limiting for alerts
        send_alert "High CPU usage: $CPU_USAGE%"
    fi
}

check_memory() {
    # Bug 8: Parsing free output unreliably  
    MEMORY_USAGE=$(free | grep Mem | awk '{printf "%.0f", $3/$2 * 100.0}')
    
    # Bug 9: No error handling if free command fails
    if [ $MEMORY_USAGE -gt $MEMORY_THRESHOLD ]; then
        echo "HIGH MEMORY: $MEMORY_USAGE%"
        send_alert "High memory usage: $MEMORY_USAGE%"
    fi
}

check_disk() {
    # Bug 10: Only checking root partition
    DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    # Bug 11: No validation of df output
    if [ $DISK_USAGE -gt $DISK_THRESHOLD ]; then
        echo "HIGH DISK: $DISK_USAGE%"
        send_alert "High disk usage: $DISK_USAGE%"
    fi
}

# Bug 12: No service availability checks
check_services() {
    SERVICES=("nginx" "mysql" "redis")
    
    for service in ${SERVICES[@]}; do
        # Bug 13: systemctl may not be available on all systems
        if ! systemctl is-active --quiet $service; then
            echo "Service $service is not running"
            # Bug 14: No automatic restart attempt
            send_alert "Service $service is down"
        fi
    done
}

send_alert() {
    MESSAGE=$1
    
    # Bug 15: No validation of email configuration
    # Bug 16: No fallback notification methods
    echo "$MESSAGE" | mail -s "System Alert" admin@company.com
    
    # Bug 17: No confirmation that alert was sent
    # Bug 18: No alert deduplication
}

# Bug 19: No command line argument handling
# Bug 20: No daemon mode or scheduling configuration

# Main execution with bugs
while true; do
    echo "Running system checks at $(date)"
    
    check_cpu
    check_memory  
    check_disk
    check_services
    
    # Bug 21: Fixed sleep interval, no configuration
    sleep 300  # 5 minutes
    
    # Bug 22: No graceful shutdown handling
    # Bug 23: No PID file management
done