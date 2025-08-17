#!/usr/bin/env bash
# guessinggame.sh

file_count() {
  ls -1 | wc -l
}

echo "How many files are in the current directory?"
read -r guess

target=$(file_count)

while true; do
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a whole number."
  elif (( guess < target )); then
    echo "Too low."
  elif (( guess > target )); then
    echo "Too high."
  else
    echo "🎉 Correct! There are $target files."
    break
  fi
  echo -n "Try again: "
  read -r guess
done
