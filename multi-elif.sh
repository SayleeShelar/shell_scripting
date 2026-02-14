#!/bin/bash

read -p "enter country name: " country_name

if [ "$country_name" = "India" ]
then
        echo "You are from India"
elif [ "$country_name" = "Nepal" ]
then
        echo "You are from Nepal"
else
        echo "You are from earth"

fi
