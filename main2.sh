#!/bin/bash

# Create employee data file
cat > employee_data.txt <<EOF
001 Kanti Clerk Product 250000 20
002 Sameer_Kumar_Rai Manager HR 50000 25
003 Anurag_Saxena Technician Server 45000 21
004 Tushar_Chuggani Manager Sales 30000 25
005 Vedant_Saksena Programmer App_Building 150000 24
EOF

# 1. Sort based on Designation
sort -k3 employee_data.txt > sorted_by_designation.txt

# 2(i). Report: Emp ID, Designation, Age
awk '{print $1, $3, $6}' employee_data.txt > report1.txt

# 2(ii). Report: Emp ID, Salary, Age
awk '{print $1, $5, $6}' employee_data.txt > report2.txt

# 3. Count total number of Managers
grep -c "Manager" employee_data.txt > total_managers.txt

# 4. Display all fields except the first
awk '{$1=""; print $0}' employee_data.txt > without_first_field.txt

# 5. Sort by Age and then by Name
sort -k6,6n -k2 employee_data.txt > sorted_by_age_name.txt

# 6. Count employees in each Designation category
awk '{count[$3]++} END {for (i in count) print i, count[i]}' employee_data.txt > designation_count.txt

# 7. Check if given files are sorted, reverse sort if not, and merge
file1="fileA.txt"
file2="fileB.txt"

# sample files
echo -e "3\n1\n2" > $file1
echo -e "6\n5\n4" > $file2

# check sort and reverse sort if needed
sort -c $file1 2>/dev/null
if [ $? -ne 0 ]; then
    sort -nr $file1 -o $file1
fi

sort -c $file2 2>/dev/null
if [ $? -ne 0 ]; then
    sort -nr $file2 -o $file2
fi

# merge both files
cat $file1 $file2 > merged.txt
