#!/bin/bash

# Function to count files
get_file_count() {
    echo $(ls -1 | wc -l)
}

echo "Welcome to the Guessing Game!"
echo "Guess how many files are in the current directory."

correct_number=$(get_file_count)

while true; do
    read -p "Enter your guess: " guess

    if [[ $guess -eq $correct_number ]]; then
        echo "Congratulations! You guessed correctly."
        break
    elif [[ $guess -lt $correct_number ]]; then
        echo "Too low. Try again."
    else
        echo "Too high. Try again."
    fi
done
