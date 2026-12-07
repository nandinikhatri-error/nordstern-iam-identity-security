#!/bin/bash

echo "NORDSTERN GMBH - ACCESS AUDIT"
echo "============================"

echo ""
echo "ACTIVE EMPLOYEES:"
awk -F',' '$6=="Active" {print $1 " - " $4 " - " $5}' employees/employees.csv

echo ""
echo "INACTIVE EMPLOYEES:"
awk -F',' '$6=="Inactive" {print $1 " - " $4 " - " $5}' employees/employees.csv

echo ""
echo "AUDIT COMPLETED"

