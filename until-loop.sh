#!/bin/bash

count=21
num=10
until [ $count -le $num ]
do
	echo "$count"
	count=$((count-1))
done
