#FCFS

#!/bin/bash

read -p "Enter the number of processes: " n

# Read burst times
for ((i=0; i<n; i++))
do
    read -p "Enter P$((i+1)) burst time: " bt
    bt_arr[i]=$bt
done

# Initialize waiting time
waitingTime=()
waitingTime[0]=0

# Calculate waiting times
for ((i=1; i<n; i++))
do
    waitingTime[i]=$(( waitingTime[i-1] + bt_arr[i-1] ))
done

# Turnaround Times
ttt=()
for (( i=0; i<n; i++ ))
do
    ttt[i]=$(( waitingTime[i] + bt_arr[i] ))
done

# Totals
tttTotal=0
waitingTimeTotal=0
for ((i=0; i<n; i++))
do
    tttTotal=$(( tttTotal + ttt[i] ))
    waitingTimeTotal=$(( waitingTimeTotal + waitingTime[i] ))
done

# Averages
avgWT=$(echo "scale=2; $waitingTimeTotal / $n" | bc)
avgTT=$(echo "scale=2; $tttTotal / $n" | bc)

# Print results in table format
echo -e "\nProcess | Burst Time | Waiting Time | Turnaround Time"
echo "-----------------------------------------------------"
for ((i=0; i<n; i++))
do
    echo "P$((i+1))       ${bt_arr[i]}           ${waitingTime[i]}             ${ttt[i]}"
done

echo -e "\nTotal Waiting Time: $waitingTimeTotal"
echo "Total Turnaround Time: $tttTotal"
echo "Average Waiting Time: $avgWT"
echo "Average Turnaround Time: $avgTT"

#--------------------------------------------------
#Shortest Job FIrst
#!/bin/bash

read -p "Enter the number of processes: " n

# Read burst times
for ((i=0; i<n; i++))
do
    read -p "Enter P$((i+1)) burst time: " bt
    bt_arr[i]=$bt
    p_arr[i]=$i   # process ID
done

# Sort by burst time (simple bubble sort)
for ((i=0; i<n; i++))
do
    for ((j=i+1; j<n; j++))
    do
        if (( bt_arr[i] > bt_arr[j] ))
        then
            # swap burst time
            temp=${bt_arr[i]}
            bt_arr[i]=${bt_arr[j]}
            bt_arr[j]=$temp
            # swap process ID
            temp=${p_arr[i]}
            p_arr[i]=${p_arr[j]}
            p_arr[j]=$temp
        fi
    done
done

# Waiting times
waitingTime=()
waitingTime[0]=0
for ((i=1; i<n; i++))
do
    waitingTime[i]=$(( waitingTime[i-1] + bt_arr[i-1] ))
done

# Turnaround times
ttt=()
for ((i=0; i<n; i++))
do
    ttt[i]=$(( waitingTime[i] + bt_arr[i] ))
done

# Totals
tttTotal=0
waitingTimeTotal=0
for ((i=0; i<n; i++))
do
    tttTotal=$(( tttTotal + ttt[i] ))
    waitingTimeTotal=$(( waitingTimeTotal + waitingTime[i] ))
done

# Averages
avgWT=$(echo "scale=2; $waitingTimeTotal / $n" | bc)
avgTT=$(echo "scale=2; $tttTotal / $n" | bc)

# Output
echo -e "\nSJF Scheduling (Non-preemptive)"
echo "Process | Burst Time | Waiting Time | Turnaround Time"
echo "-----------------------------------------------------"
for ((i=0; i<n; i++))
do
    echo "P$((p_arr[i]+1))       ${bt_arr[i]}           ${waitingTime[i]}             ${ttt[i]}"
done
echo -e "\nAverage Waiting Time: $avgWT"
echo "Average Turnaround Time: $avgTT"


#--------------------------------------------------
#Round Robin

#!/bin/bash

read -p "Enter the number of processes: " n
read -p "Enter Time Quantum: " q

# Read burst times
for ((i=0; i<n; i++))
do
    read -p "Enter P$((i+1)) burst time: " bt
    bt_arr[i]=$bt
    rem_bt[i]=$bt   # remaining burst time
    waitingTime[i]=0
    ttt[i]=0
done

time=0  # global time
doneFlag=0

# Loop until all processes complete
while (( doneFlag < n ))
do
    for ((i=0; i<n; i++))
    do
        if (( rem_bt[i] > 0 ))
        then
            if (( rem_bt[i] > q ))
            then
                time=$((time + q))
                rem_bt[i]=$((rem_bt[i] - q))
            else
                time=$((time + rem_bt[i]))
                waitingTime[i]=$((time - bt_arr[i]))
                rem_bt[i]=0
                ((doneFlag++))
            fi
        fi
    done
done

# Turnaround times
for ((i=0; i<n; i++))
do
    ttt[i]=$(( waitingTime[i] + bt_arr[i] ))
done

# Totals
tttTotal=0
waitingTimeTotal=0
for ((i=0; i<n; i++))
do
    tttTotal=$(( tttTotal + ttt[i] ))
    waitingTimeTotal=$(( waitingTimeTotal + waitingTime[i] ))
done

# Averages
avgWT=$(echo "scale=2; $waitingTimeTotal / $n" | bc)
avgTT=$(echo "scale=2; $tttTotal / $n" | bc)

# Output
echo -e "\nRound Robin Scheduling (q=$q)"
echo "Process | Burst Time | Waiting Time | Turnaround Time"
echo "-----------------------------------------------------"
for ((i=0; i<n; i++))
do
    echo "P$((i+1))       ${bt_arr[i]}           ${waitingTime[i]}             ${ttt[i]}"
done
echo -e "\nAverage Waiting Time: $avgWT"
echo "Average Turnaround Time: $avgTT"

