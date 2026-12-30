#!/usr/bin/env bash

count_files() {
  find . -maxdepth 1 -type f | wc -l | tr -d '[:space:]'
}

file_count=$(count_files)
printf 'How many files are in the current directory?\n'

while true; do
  if ! read -r -p 'Your guess: ' guess; then
    printf '\nNo guess was entered. Please run the program again.\n'
    exit 1
  fi

  guess=${guess%$'\r'}
  if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
    printf 'Please enter a whole number.\n'
    continue
  fi

  guess=$((10#$guess))
  if (( guess < file_count )); then
    printf 'Your guess is too low. Try again.\n'
  elif (( guess > file_count )); then
    printf 'Your guess is too high. Try again.\n'
  else
    printf 'Congratulations! You guessed the number of files correctly.\n'
    break
  fi
done
