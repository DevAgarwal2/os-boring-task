#!/bin/bash

if [ $# -ge 2 ]
then
    src=$1
    dest=$2
else
    echo -n "Enter source file: "
    read src
    echo -n "Enter destination file: "
    read dest
fi

if [ ! -f "$src" ]
then
    echo "Source file not found"
    exit 1
fi

cp "$src" "$dest"
echo "File copied."

echo "Contents of destination file:"
cat "$dest"

lines=$(wc -l < "$dest")
words=$(wc -w < "$dest")
chars=$(wc -c < "$dest")
newlines=$lines

echo "File name: $dest" > Third_File.txt
echo "Lines: $lines" >> Third_File.txt
echo "Newlines: $newlines" >> Third_File.txt
echo "Words: $words" >> Third_File.txt
echo "Characters: $chars" >> Third_File.txt
