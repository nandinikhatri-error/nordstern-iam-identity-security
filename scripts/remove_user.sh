#!/bin/bash

echo "NORDSTERN GMBH - EMPLOYEE OFFBOARDING"
echo "-------------------------------------"

read -p "Enter username: " username

if grep -q "^$username," employees/employees.csv; then
    sed -i '' "s/^$username,\(.*\),Active$/$username,\1,Inactive/" employees/employees.csv
    echo "SUCCESS: Employee marked Inactive."
else
    echo "ERROR: User not found."
fi
