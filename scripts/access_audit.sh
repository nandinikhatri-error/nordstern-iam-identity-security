#!/bin/bash

REPORT="reports/access_audit.txt"

{
echo "NORDSTERN GMBH - ACCESS AUDIT"
echo "============================"
echo "Audit Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

echo "ACTIVE EMPLOYEES:"
awk -F',' '$6=="Active" {print $1 " - " $4 " - " $5}' employees/employees.csv

echo ""
echo "INACTIVE EMPLOYEES:"
awk -F',' '$6=="Inactive" {print $1 " - " $4 " - " $5}' employees/employees.csv

echo ""
echo "AUDIT COMPLETED"
} > "$REPORT"

echo "Audit saved to $REPORT"
