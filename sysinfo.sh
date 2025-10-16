#!/bin/bash

# Display title
echo "==================================="
echo "  Intermediate Bash Scripting Lab  "
echo "==================================="

# Display menu options
while true; do
    echo ""
    echo "Welcome, select one of the following options using the number keys:"
    echo "1) Show System Info"
    echo "2) Show Disk Usage"
    echo "3) Show Current Users"
    echo "4) Exit"

    read -p "Enter your choice [1-4]: " choice

    if [ "$choice" == "1" ]; then
        echo " System Information: "
        echo "---------------------"
        echo "Operating System: $(source /etc/os-release && echo "$NAME $VERSION")"
        echo "Hostname: $(hostname)"
        echo "Kernel Version: $(uname -r)"
        echo -n "Uptime: "
        uptime | awk -F'(up |, [0-9]+ user)' '{print $2}'
        read -p "Press [Enter] key to return to the menu..."

    elif [ "$choice" == "2" ]; then
        echo " Disk Usage: "
        echo "-------------"
        df -h
        read -p "Press [Enter] key to return to the menu..."

    elif [ "$choice" == "3" ]; then
        echo " Current Logged-in Users: "
        echo "--------------------------"
        who

        echo ""
        echo " Processes Running by Each User: "
        echo "---------------------------------"

        #Get unique list of logged-in users
        users=$(who | awk '{print $1}' | sort | uniq)

        for user in $users; do
            echo ""
            echo User: $user
            ps -u $user -o pid,comm | tail -n +2
        done
        read -p "Press [Enter] key to return to the menu..."
    elif [ "$choice" == "4" ]; then
        echo "Exiting the script. Goodbye!"
        break
    else
        echo "Invalid option. Please try again."
    fi
done