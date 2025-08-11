#!/bin/bash

questions=(
  "Translate the number 'One' to Italian"
  "Translate the number 'Five' to Italian"
  "Translate the number 'Ten' to Italian"
  "Translate 'Monday' to Italian"
  "Translate 'Friday' to Italian"
  "Translate 'Today' to Italian"
  "Translate 'Tomorrow' to Italian"
  "Translate 'Yesterday' to Italian"
  "Translate 'Year' to Italian"
  "Translate 'Week' to Italian"
)

answers=(
  "uno"
  "cinque"
  "dieci"
  "lunedì"
  "venerdì"
  "oggi"
  "domani"
  "ieri"
  "anno"
  "settimana"
)

score=0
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

echo "Level 3: Numbers and Days"
sleep 2

for i in ${!questions[@]}; do
  clear
  echo "Question $((i+1)): ${questions[i]}"
  while true; do
    read -p "Your answer: " answer

    # Normalize input
    answer=$(echo "$answer" | tr '[:upper:]' '[:lower:]' | xargs)

    if [[ "$answer" == "finish" ]]; then
      echo "finish"
      echo -e "\e[36mYour total score: $score/100\e[0m"
      exit 0
    elif [[ "$answer" == "status" ]]; then
      show_status
    else
      clean_answer=$(echo "$answer" | sed "s/[’']//g; s/à/a/g; s/è/e/g; s/é/e/g; s/ì/i/g; s/ò/o/g; s/ù/u/g")
      clean_correct=$(echo "${answers[i]}" | sed "s/[’']//g; s/à/a/g; s/è/e/g; s/é/e/g; s/ì/i/g; s/ò/o/g; s/ù/u/g")

      if [[ "$clean_answer" == "$clean_correct" ]]; then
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
echo -e "\e[36mYour total score: $score/100\e[0m"

