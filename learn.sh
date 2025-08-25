#!/bin/bash

#this is a comment
echo "Hello World!"

#variable
name="Arafat"
age=24

echo "name is $name & age is $age"

Hostname=$(hostname)
echo "Name of the hostname is $Hostname"

readonly job="student"
echo "job is $job"
job="Business"
echo "job is $job"

#Arrays

myArray=(1 2 Arafat "Age is 24")

echo "Name is ${myArray[2]} & ${myArray[3]} " 

echo "All the value in my array are: ${myArray[*]}"

echo "Value from the index 1-3 ${myArray[*]:1:3}"

#Update Array

myArray+=(New 10 30 Abdullah)
echo "All the value in my array are: ${myArray[*]}"

myArray[2]=Sifat
echo "Name is ${myArray[2]} & ${myArray[3]} "

#Delete Array

unset myArray[2]
echo "Name is ${myArray[2]} "

declare -A myarray

myarray=( [name]=Arafat [city]=dhaka [age]=24 )

echo "${myarray['city']}"

text="Hey i'm abdullah sardar"

echo "Length of the value is : ${#text}"

# echo "Uppercase of the text is : ${text^^}"
# echo "Lowercase of the text is : ${text,,}"

echo "Replacing sardar with Arafat : ${text/sardar/Arafat}"

echo "${text:8:10}"
