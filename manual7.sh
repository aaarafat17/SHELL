#!/bin/bash

echo "Enter number of memory blocks: "
read nb
echo "Enter sizes of $nb blocks:"
for ((i=0;i<nb;i++))
do
    read b
    block[$i]=$b
    flag[$i]=0
done

echo "Enter number of processes: "
read np
echo "Enter sizes of $np processes:"
for ((i=0;i<np;i++))
do
    read p
    process[$i]=$p
done

# ---------- FIRST FIT ----------
echo -e "\n----- FIRST FIT -----"
for ((i=0;i<np;i++))
do
    allocated=0
    for ((j=0;j<nb;j++))
    do
        if [[ ${flag[$j]} -eq 0 && ${block[$j]} -ge ${process[$i]} ]]
        then
            echo "Process $((i+1)) of size ${process[$i]} allocated to block $((j+1)) of size ${block[$j]}"
            flag[$j]=1
            allocated=1
            break
        fi
    done
    if [[ $allocated -eq 0 ]]
    then
        echo "Process $((i+1)) of size ${process[$i]} not allocated"
    fi
done

# Reset flags for next fit types
for ((i=0;i<nb;i++)); do flag[$i]=0; done

# ---------- BEST FIT ----------
echo -e "\n----- BEST FIT -----"
for ((i=0;i<np;i++))
do
    best=-1
    for ((j=0;j<nb;j++))
    do
        if [[ ${flag[$j]} -eq 0 && ${block[$j]} -ge ${process[$i]} ]]
        then
            if [[ $best -eq -1 || ${block[$j]} -lt ${block[$best]} ]]
            then
                best=$j
            fi
        fi
    done
    if [[ $best -ne -1 ]]
    then
        echo "Process $((i+1)) of size ${process[$i]} allocated to block $((best+1)) of size ${block[$best]}"
        flag[$best]=1
    else
        echo "Process $((i+1)) of size ${process[$i]} not allocated"
    fi
done

# Reset flags
for ((i=0;i<nb;i++)); do flag[$i]=0; done

# ---------- WORST FIT ----------
echo -e "\n----- WORST FIT -----"
for ((i=0;i<np;i++))
do
    worst=-1
    for ((j=0;j<nb;j++))
    do
        if [[ ${flag[$j]} -eq 0 && ${block[$j]} -ge ${process[$i]} ]]
        then
            if [[ $worst -eq -1 || ${block[$j]} -gt ${block[$worst]} ]]
            then
                worst=$j
            fi
        fi
    done
    if [[ $worst -ne -1 ]]
    then
        echo "Process $((i+1)) of size ${process[$i]} allocated to block $((worst+1)) of size ${block[$worst]}"
        flag[$worst]=1
    else
        echo "Process $((i+1)) of size ${process[$i]} not allocated"
    fi
done
