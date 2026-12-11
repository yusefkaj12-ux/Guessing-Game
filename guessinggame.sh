#!/usr/bin/env bash

# Guessing Game: count regular files in the current directory.

count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

check_guess() {
    if ! [[ "$1" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative number."
        return 1
    fi

    if [ "$1" -lt "$file_count" ]; then
        echo "Your guess is too low. Try again."
        return 1
    elif [ "$1" -gt "$file_count" ]; then
        echo "Your guess is too high. Try again."
        return 1
    else
        echo "Congratulations! You guessed the correct number of files."
        return 0
    fi
}

file_count=$(count_files)
echo "Guessing Game"
echo "How many regular files are in the current directory?"

while true; do
    read -r -p "Your guess: " guess
    if check_guess "$guess"; then
        break
    fi
done
