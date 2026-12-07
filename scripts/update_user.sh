#!/bin/bash

echo "NORDSTERN GMBH - EMPLOYEE ROLE UPDATE"
echo "-------------------------------------"

read -p "Enter username: " username
read -p "New department: " department
read -p "New role: " role

if grep -q "^$username," employees/employees.csv; then
    awk -F',' -v OFS=',' -v user="$username" -v dept="$department" -v newrole="$role" '
    $1 == user {
        $4 = dept
        $5 = newrole
    }
    { print }
    ' employees/employees.csv > employees/temp.csv

    mv employees/temp.csv employees/employees.csv
    echo "SUCCESS: Employee details updated."
else
    echo "ERROR: User not found."
fi
