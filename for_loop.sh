#!/bin/bash

for i in {1..10}
do
	echo "$i"
done


for i in 1 2 3 4 5
do
	echo "$i"
done

items="/home/saylee/shell_scripting/file.txt"
for i in $(cat $items)
do
	echo "$i"
done
