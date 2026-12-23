#!/bin/bash
# Reference examples: if, if-elif-else, for, while
# Each example is independent; read top to bottom.

echo "--- 1. if ---"
age=20
if [ $age -ge 18 ]
then
    echo "You are an adult"
fi

echo "--- 2. if-elif-else ---"
marks=82
if [ $marks -ge 90 ]
then
    echo "Grade A+"
elif [ $marks -ge 75 ]
then
    echo "Grade A"
elif [ $marks -ge 50 ]
then
    echo "Grade B"
else
    echo "Fail"
fi

echo "--- 3. for (range) ---"
for i in {1..5}
do
    echo $i
done

echo "--- 3b. for (list) ---"
for i in 1 2 3 4 5
do
    echo "Number: $i"
done

echo "--- 4. while ---"
i=1
while [ $i -le 5 ]
do
    echo $i
    i=$((i + 1))
done
