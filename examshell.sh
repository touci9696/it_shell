#!/bin/bash

exam_duration=$((4 * 60 * 60))  # 4 ساعات بالثواني
start_time=0
end_time=0
exam_running=false
subject_file=""

show_header() {
  clear
  echo -e "\e[1;36m=============================================\e[0m"
  echo -e "\e[1;33m           🏆   EXAM MODE - 42   🏆\e[0m"
  echo -e "\e[1;36m=============================================\e[0m"
  echo -e "\e[1;37mWelcome to your Italian Quiz Exam\e[0m"
  echo
  echo -e "\e[90mCreated by \e[1;35mAida\e[0m \e[90mand \e[1;34mMohamed\e[0m"
  echo -e "\e[1;34m─────────────────────────────────────────────\e[0m"
  echo -e "\e[1;37mDescription:\e[0m"
  echo "- You have 4 hours to complete the exam."
  echo "- The questions will start right after you select level and press Enter."
  echo "- Commands:"
  echo "    \e[1;32mfinish\e[0m  -> End the exam early"
  echo "    \e[1;36mstatus\e[0m  -> Check remaining time"
  echo -e "\e[1;34m─────────────────────────────────────────────\e[0m"
  echo
}

choose_level() {
  while true; do
    read -p "Choose level (1, 2 or 3): " level
    case "$level" in
      1|2|3)
        subject_file="$(dirname "$0")/subjects/lessons_level${level}.sh"
        if [[ -f "$subject_file" ]]; then
          echo -e "\e[1;32mYou selected Level $level.\e[0m"
          break
        else
          echo -e "\e[1;31mFile for Level $level not found: $subject_file\e[0m"
        fi
        ;;
      *)
        echo -e "\e[1;31mInvalid level. Please enter 1, 2 or 3.\e[0m"
        ;;
    esac
  done
  read -p "Press Enter to start the exam..."
}

start_exam() {
  clear
  start_time=$(date +%s)
  end_time=$((start_time + exam_duration))
  exam_running=true
  echo -e "\e[1;32mExam started! You have 4 hours.\e[0m"
  echo
  bash "$subject_file"
}

check_status() {
  if ! $exam_running; then
    echo "No exam is currently running."
    return
  fi
  current_time=$(date +%s)
  remaining=$((end_time - current_time))
  if (( remaining <= 0 )); then
    echo -e "\e[1;31mTime is up!\e[0m"
    finish_exam
  else
    hrs=$((remaining / 3600))
    mins=$(((remaining % 3600) / 60))
    secs=$((remaining % 60))
    echo -e "\e[1;36mTime remaining: ${hrs}h ${mins}m ${secs}s\e[0m"
  fi
}

finish_exam() {
  exam_running=false
  echo -e "\e[1;33mExam finished. Well done!\e[0m"
  exit 0
}

show_header
choose_level
start_exam

while $exam_running; do
  read -p "> " cmd
  case $cmd in
    status) check_status ;;
    finish) finish_exam ;;
    "") ;;
    *) echo -e "\e[1;31mUnknown command: $cmd\e[0m" ;;
  esac
done

