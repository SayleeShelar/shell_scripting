
#!/bin/bash

read -p "enter your age: " age

if [ $age -gt 18 ]
then 
	echo "you are eligible to vote"
else
	echo " you are not eligible to vote"
fi

