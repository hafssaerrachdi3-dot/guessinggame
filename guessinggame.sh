#!/usr/bin/env bash
# File: guessinggame.sh

function count_files {
    echo $(ls -1 | wc -l)
}

target=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $target ]]
do
    read -p "Enter your guess: " guess

    if ! [[ $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid positive number."
    elif [[ $guess -lt $target ]]
    then
        echo "Your guess is too low. Try again!"
    elif [[ $guess -gt $target ]]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the correct number of files: $target"
    fi
done
