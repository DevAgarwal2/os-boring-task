#!/bin/bash

# Create employees.txt file
cat > employees.txt <<EOF
001 | Kanti | Clerk | Product | 250000 | 20
002 | Sameer Kumar Rai | Manager | HR | 50000 | 25
003 | Anurag Saxena | Technician | Server | 45000 | 21
004 | Tushar Chuggani | Manager | Sales | 30000 | 25
005 | Vedant Saksena | Programmer | App Building | 150000 | 24
EOF

# 1. Remove all blank lines
sed -i '/^$/d' employees.txt

# 2. Search for names containing saxena or saksena
grep -iE "saxena|saksena" employees.txt > found_names.txt

# 3. Identify lines longer than 15 characters
awk 'length($0) > 15' employees.txt > long_lines.txt

# 4. List all ordinary files not writable
find . -type f ! -writable > non_writable_files.txt

# 5. Youngest person who is not a Manager
awk -F'|' '$3 !~ /Manager/ {print $2, $3, $6}' employees.txt | sort -k3n | head -1 > youngest_non_manager.txt

# 6. Process emp.dat file
cat > emp.dat <<EOF
001 Kanti HR 25 M Clerk 20000
002 Sameer HR 35 M Manager 30000
003 Rakesh Sales 45 M Director 80000
004 Neha Product 28 F Clerk 25000
005 Tushar IT 40 M Manager 40000
EOF

# Create department files and calculate Net Salary
while read id name dept age gender desig basic
do
    case $desig in
        Clerk)
            hra=1000
            tax=$(echo "0.05 * $basic" | bc)
            net=$(echo "$basic + $hra - $tax" | bc)
            ;;
        Manager)
            hra=2000
            tax=$(echo "0.10 * $basic" | bc)
            net=$(echo "$basic + $hra - $tax" | bc)
            ;;
        Director)
            hra=5000
            sp_inc=20000
            tax=$(echo "0.20 * $basic" | bc)
            net=$(echo "$basic + $hra + $sp_inc - $tax" | bc)
            ;;
    esac

    echo "$id $name $dept $age $gender $desig $basic $net" >> "${dept}.txt"
done < emp.dat

# Count total Clerks, Managers, Directors
awk '{count[$6]++} END {for (i in count) print i, count[i]}' emp.dat > designation_summary.txt
