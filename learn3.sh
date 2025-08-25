#!/bin/bash

# for num in 10 20 30 40 50 
# do
#     echo "Number is $num"
#     done

# for name in Arafat Monmoy Mihad Saleh Mahmud 
# do
#     echo "Name is $name"
#     done
    # sum=0
    # for i in {1..2}
    # do
    #     let sum+=$i
    #     done
    #     echo "Sum is $sum"

    # num=10
    # count=0

    # while [ $count -le $num ]
    # do 
    #     echo "Count is $count"
    #     let count++
    #     done

         num=0
    count=10

    until [ $num == $count ]
    do 
        echo "Count is $count"
        sleep 1
        let count--
        done