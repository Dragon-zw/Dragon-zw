#!/bin/bash

# Shell script to calculate simple interest

read -p "Enter the principal amount: " principal
read -p "Enter the rate of interest (%): " roi
read -p "Enter the time (years): " time

if [[ ! $principal =~ ^[0-9]+([.][0-9]+)?$ || ! $roi =~ ^[0-9]+([.][0-9]+)?$ || ! $time =~ ^[0-9]+([.][0-9]+)?$ ]]; then
  echo "Please enter valid numeric values."
  exit 1
fi

simple_interest=$(awk "BEGIN {printf \"%.2f\", $principal * $roi * $time / 100}")
amount=$(awk "BEGIN {printf \"%.2f\", $principal + $simple_interest}")

echo "Simple Interest is: $simple_interest"
echo "Amount is: $amount"
