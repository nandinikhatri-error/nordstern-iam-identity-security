#!/bin/bash

echo "NORDSTERN GMBH - EMPLOYEE ONBOARDING"
echo "------------------------------------"

read -p "Username: " username
read -p "First name: " first
read -p "Last name: " last
read -p "Department: " department
read -p "Role: " role

if grep -q "^$username," employees/employees.csv; then
    echo "ERROR: User already exists!"
    exit 1
fi

echo "$username,$first,$last,$department,$role,Active" >> employees/employees.csv

echo "SUCCESS: Employee created!"
