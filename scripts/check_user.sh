#!/bin/bash

echo "NORDSTERN GMBH - IAM USER CHECK"
echo "--------------------------------"

read -p "Enter employee username: " username

employee=$(grep "^$username," employees/employees.csv)

if [ -n "$employee" ]; then
    echo "User found!"
    echo "$employee"
else
    echo "User not found!"
fi
