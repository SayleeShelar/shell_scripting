#!/bin/bash

echo "choose an option"
echo "a - to display date"
echo "b - to list all the files"

read choice

case $choice in
	a)date;;
	b)ls;;
	*)echo "invalid choice"
esac
