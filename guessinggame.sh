#!/usr/bin/env bash
# File: guessinggame.sh

function count_files {
    ls -1 | wc -l
}

correct=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $correct ]]
do
    read -p "Enter your guess: " guess

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid non-negative integer."
        guess=-1
    elif [[ $guess -lt $correct ]]
    then
        echo "Your guess is too low. Try again!"
    elif [[ $guess -gt $correct ]]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the right number of files: $correct."
    fi
done
