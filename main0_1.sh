#!/bin/bash
# Script to generate series of numbers multiplied by 5

echo "Enter the limit:"
read n

echo "Series:"
i=1
while [ $i -le $n ]
do
  result=$((i * 5))
  echo "$result"
  i=$((i + 1))
done
