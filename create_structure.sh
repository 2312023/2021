#!/bin/bash

months=("01" "02" "03" "04" "05" "06" "07" "08" "09" "10" "11" "12")

for month in "${months[@]}"
do
    mkdir -p "$month"

    for day in {1..31}
    do
        day=$(printf "%02d" $day)

        mkdir -p "$month/$day"

        FILE="$month/$day/README.md"

        echo "# Stock Notes — 2025-$month-$day" > "$FILE"
        echo "" >> "$FILE"
        echo "Daily auto-created folder for tracking stock notes." >> "$FILE"
        echo "" >> "$FILE"
        echo "You can write anything for this date here." >> "$FILE"
    done
done

