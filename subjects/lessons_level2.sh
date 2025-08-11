#!/bin/bash

questions=(
  "Translate 'Where is the bathroom?' to Italian"
  "Translate 'I don't understand' to Italian"
  "Translate 'How much does it cost?' to Italian"
  "Translate 'Can you help me?' to Italian"
  "Translate 'I speak a little Italian' to Italian"
  "Translate 'What time is it?' to Italian"
  "Translate 'I would like a coffee' to Italian"
  "Translate 'I am hungry' to Italian"
  "Translate 'Do you speak English?' to Italian"
  "Translate 'Where are you from?' to Italian"
)

answers=(
  "dove è il bagno"
  "non capisco"
  "quanto costa"
  "puoi aiutarmi"
  "parlo un po' di italiano"
  "che ore sono"
  "vorrei un caffè"
  "ho fame"
  "parli inglese"
  "di dove sei"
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

echo "Level 2: Basic Phrases and Questions"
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

