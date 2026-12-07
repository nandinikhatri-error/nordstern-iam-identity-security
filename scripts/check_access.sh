#!/bin/bash

echo "NORDSTERN GMBH - ACCESS CONTROL"
echo "------------------------------"

read -p "Username: " username
read -p "Required group: " required_group

if grep -q "^$required_group,.*,$username$" groups/access_groups.csv; then
    echo "ACCESS GRANTED"
else
    echo "ACCESS DENIED"
fi
