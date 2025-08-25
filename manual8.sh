#!/bin/bash

read -p "Enter number of frames: " f
read -p "Enter reference string (space separated): " -a ref

frames=()
faults=0

for page in "${ref[@]}"
do
    # Check if page is already in frame
    found=0
    for x in "${frames[@]}"; do
        if [[ $x -eq $page ]]; then
            found=1
            break
        fi
    done

    if [[ $found -eq 0 ]]; then
        faults=$((faults+1))
        if [[ ${#frames[@]} -lt $f ]]; then
            frames+=($page)
        else
            frames=("${frames[@]:1}" "$page")
        fi
    fi
    echo "Page: $page -> Frames: ${frames[@]}"
done

echo "Total Page Faults (FIFO): $faults"


#------------------------------------------------------------

#!/bin/bash

read -p "Enter number of frames: " f
read -p "Enter reference string (space separated): " -a ref

frames=()
faults=0
use=()

for i in "${!ref[@]}"
do
    page=${ref[i]}
    found=0

    for x in "${frames[@]}"; do
        if [[ $x -eq $page ]]; then
            found=1
            break
        fi
    done

    if [[ $found -eq 0 ]]; then
        faults=$((faults+1))
        if [[ ${#frames[@]} -lt $f ]]; then
            frames+=($page)
        else
            # Find least recently used
            lru_index=0
            lru_val=${use[${frames[0]}]}
            for ((j=1; j<${#frames[@]}; j++)); do
                val=${use[${frames[j]}]}
                if [[ $val -lt $lru_val ]]; then
                    lru_val=$val
                    lru_index=$j
                fi
            done
            frames[$lru_index]=$page
        fi
    fi

    use[$page]=$i
    echo "Page: $page -> Frames: ${frames[@]}"
done

echo "Total Page Faults (LRU): $faults"

#------------------------------------------------------------

#!/bin/bash

read -p "Enter number of frames: " f
read -p "Enter reference string (space separated): " -a ref

frames=()
faults=0
freq=()

for page in "${ref[@]}"
do
    found=0
    for x in "${frames[@]}"; do
        if [[ $x -eq $page ]]; then
            found=1
            freq[$page]=$((freq[$page]+1))
            break
        fi
    done

    if [[ $found -eq 0 ]]; then
        faults=$((faults+1))
        if [[ ${#frames[@]} -lt $f ]]; then
            frames+=($page)
            freq[$page]=1
        else
            # Find least frequently used
            lfu_index=0
            lfu_val=${freq[${frames[0]}]}
            for ((j=1; j<${#frames[@]}; j++)); do
                val=${freq[${frames[j]}]}
                if [[ $val -lt $lfu_val ]]; then
                    lfu_val=$val
                    lfu_index=$j
                fi
            done
            unset freq[${frames[$lfu_index]}]
            frames[$lfu_index]=$page
            freq[$page]=1
        fi
    fi
    echo "Page: $page -> Frames: ${frames[@]}"
done

echo "Total Page Faults (LFU): $faults"
