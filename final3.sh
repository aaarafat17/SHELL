# #!/bin/bash

# # let a=5+4

# # echo "addition: $a"

# # let a=5-4

# # echo "minus: $a"

# # let a++

# # echo "$a"

# # let "a = 4*5"
# # echo "Multiplication: $a"

# # expr 5 + 4
# # expr "5 + 4"

# # expr 5 \* 5

# # let c=1+2
# # d=$((1+2))
# # expr 1 + 2
# # echo "Let: $c & ()> $d"

# # echo "scale=4; 20/5" | bc

# # e="hello world"

# # echo ${#e}

# # read -p "Input your number 1: " num1
# # read -p "Input your number 2: " num2

# # let sum=$num1+$num2

# # echo "$sum"

# # s="Ami Chilam"

# # echo ${s[@]//m/n}

# age=19
#  if [ $age == 18 ] #gap is must
# then 
# echo "You're Adult"
# elif [ $age -gt 18 ]
# then
# echo "You're also Adult"
# else
# echo "You're Child"
# fi


# Car="Rambo"

# case $Car in 
# "Rambo") echo "You're wrong this is a rambo";;
# "BMW") echo "You're right this is a bmw";;
# *) echo "Invalid"

# esac


# for i in {1..10}
# do
# echo "$i"
# done

# for ((i=0; i<=5;  i++))
# do
# echo "$i"
# done
# i=0
# while [ $i -le 10 ]
# do
#   echo "$i"
#   let i++
#   done
# counter=0
# n=5
# until [ $counter -gt $n ]
# do
# echo "$counter"
# let counter++
# done

arr=(Ami ki janina )

echo ${arr[@]}