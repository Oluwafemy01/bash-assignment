#!/bin/bash

read -p "Enter your name:" Name >> logs/user_info.log
read -p "Enter your age:" Age >> logs/user_info.log
read -p "Enter your country:" Country >> logs/user_info.log

##validate age as a numeric
if [[ "$Age" =~ ^[0-9]+$ ]]; then
    echo "$Age is a valid age input" >> logs/user_info.log
else
    echo "Please provide a valid positive number as age" >> logs/user_info.log
fi

## category seperation of age
if [[ "$Age" -lt 18 && "$Age" -gt 0 ]]; then
    echo "$Age falls into the category of minors" >> logs/user_info.log
elif [[ "$Age" -ge 18 && "$Age" -le 65 ]]; then
    echo "$Age falls within the adult category" >> logs/user_info.log
elif [[ "$Age" -gt 65 ]]; then
    echo "$Age falls within the senior category" >> logs/user_info.log
elif [[ "$Age" -eq 0 ]]; then
    echo "$Name is a newborn and not up to a year old" >> logs/user_info.log
else
    echo "$Age is not a valid age" >> logs/user_info.log
fi
