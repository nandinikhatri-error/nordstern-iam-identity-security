#!/bin/bash

echo "NORDSTERN GMBH - ACCESS CONTROL"
echo "--------------------------------"

read -p "Username: " username
read -p "Required group: " required_group

employee=$(grep "^$username," employees/employees.csv)

if [ -z "$employee" ]; then
    echo "ACCESS DENIED - USER NOT FOUND"
    exit 1
fi

status=$(echo "$employee" | awk -F',' '{print $6}')

if [ "$status" != "Active" ]; then
    echo "ACCESS DENIED - ACCOUNT INACTIVE"
    exit 1
fi

if grep -q "^$required_group,.*,$username$" groups/access_groups.csv; then
    echo "ACCESS GRANTED"
else
    echo "ACCESS DENIED - GROUP MEMBERSHIP REQUIRED"
fi
