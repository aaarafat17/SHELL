#!/bin/bash

# read -p "Please enter your name : " name
# echo "Hey $name Welcome"

# x=10
# y=20

# let sum=$x+$y
# echo "$sum"
# echo "Multiplication : $(($x*$y))"

read -p "Enter Your Age: " age

# if [ $age -gt 17 ]
# then
# echo "You can vote"
# else
# echo "You can't vote"
# fi

if [ $age == 18 ] || [ $age -lt 18 ] 
then
echo "You can't vote"
elif [ $age -gt 18 ] && [ $age -lt 60 ]
then
echo " You can vote"
else
echo "You can't vote"
fi

#case

echo "Enter Your Option: "
echo "a = To see the current date"
echo "b = to see the list"
echo "e = exit"
read choice

case $choice in
        a) date;;
        b) ls;;
        e) return 0;;
        *) echo "Invalid input"
          
        esac

        M=20
        [ $M == 20 ] && echo " He has money " || echo "He don't have"