#!/bin/bash

questions=(
  "Translate 'Hello' to Italian"
  "Translate 'Goodbye' to Italian"
  "Translate 'Thank you' to Italian"
  "Translate 'Please' to Italian"
  "Translate 'Yes' to Italian"
  "Translate 'No' to Italian"
  "Translate 'Good morning' to Italian"
  "Translate 'Good night' to Italian"
  "Translate 'How are you?' to Italian"
  "Translate 'My name is...' to Italian"
)

answers=(
  "ciao"
  "arrivederci"
  "grazie"
  "per favore"
  "sì"
  "no"
  "buongiorno"
  "buonanotte"
  "come stai"
  "mi chiamo"
)

score=0
indices=($(seq 0 $((${#questions[@]}-1)) | shuf))

start_time=$1
exam_duration=$2
time_up_shown=false

show_status() {
  current_time=$(date +%s)
  elapsed=$((current_time - start_time))
  remaining=$((exam_duration - elapsed))
  if (( remaining <= 0 )); then
    if ! $time_up_shown; then
      echo -e "\e[31mTime is up!\e[0m"
      time_up_shown=true
    fi
    echo -e "\e[31mTime remaining: 0h 0m 0s\e[0m"
  else
    hrs=$((remaining / 3600))
    mins=$(((remaining % 3600) / 60))
    secs=$((remaining % 60))
    echo -e "\e[36mTime remaining: ${hrs}h ${mins}m ${secs}s\e[0m"
  fi
}

echo "Level 1: Basic Greetings and Simple Words"
echo "Type 'finish' to end, 'status' to check remaining time."
sleep 2

for i in "${indices[@]}"; do
  clear
  echo "Question: ${questions[i]}"
  while true; do
    read -p "Your answer: " answer

    answer=$(echo "$answer" | tr '[:upper:]' '[:lower:]' | xargs)

    if [[ "$answer" == "finish" ]]; then
      echo "finish"
      echo "Your total score: $score/100"
      exit 0
    elif [[ "$answer" == "status" ]]; then
      show_status
    else
      if [[ "$answer" == "${answers[i]}" ]]; then
        echo -e "\e[32mCorrect! +10 points.\e[0m"
        score=$((score + 10))
      else
        echo -e "\e[31mWrong! Correct answer: ${answers[i]}\e[0m"
      fi
      sleep 2
      break
    fi
  done
done

clear
echo "Your total score: $score/100"

