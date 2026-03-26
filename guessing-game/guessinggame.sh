#!/usr/bin/env bash

count_files() {
    ls -1 | wc -l
}

actual=$(count_files)

echo "Welcome to the Guessing Game!"
echo "Guess how many files are in the current directory."

while true
do
    echo -n "Enter your guess: "
    read guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Enter a valid number."
        continue
    fi

    if [ "$guess" -lt "$actual" ]; then
        echo "Too low!"
    elif [ "$guess" -gt "$actual" ]; then
        echo "Too high!"
    else
        echo "Correct! Congratulations 🎉"
        break
    fi
done
