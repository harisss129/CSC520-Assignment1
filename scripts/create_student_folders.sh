#!/bin/bash

BASE=~/linux_assignment
INPUT_FILE="$BASE/student_list.txt"
OUTPUT_DIR="$BASE/student_submissions"
LOG_FILE="$BASE/logs/folder_creation.log"

if [ ! -f "$INPUT_FILE" ]; then
  echo "ERROR: student_list.txt not found!"
  echo "Please place student_list.txt inside ~/linux_assignment/"
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

echo "=============================" >> "$LOG_FILE"
echo "Timestamp: $(date)" >> "$LOG_FILE"
echo "=============================" >> "$LOG_FILE"

total_students=0
declare -A groups_created

while IFS=$'\t' read -r no matric name class group; do

  [ "$no" = "No" ] && continue

  if [ -z "$no" ] || [ -z "$matric" ] || [ -z "$group" ]; then
    echo "[SKIP] Malformed line: $no $matric $group" >> "$LOG_FILE"
    continue
  fi

  matric=$(echo "$matric" | xargs)
  group=$(echo "$group" | xargs)

  group_folder="Group_$group"
  group_folder="${group_folder// /_}"

  mkdir -p "$OUTPUT_DIR/$group_folder/$matric"

  echo "  Created: $group_folder/$matric"
  echo "[CREATED] $group_folder/$matric at $(date +%H:%M:%S)" >> "$LOG_FILE"

  groups_created["$group_folder"]=1
  ((total_students++))

done < "$INPUT_FILE"

echo ""
echo "============================================"
echo "  SUMMARY"
echo "  Total students processed : $total_students"
echo "  Total groups created     : ${#groups_created[@]}"
echo ""
echo "  List of all groups created:"
for grp in $(echo "${!groups_created[@]}" | tr ' ' '\n' | sort); do
  echo "    - $grp"
done
echo "============================================"

echo "" >> "$LOG_FILE"
echo "SUMMARY:" >> "$LOG_FILE"
echo "Total students : $total_students" >> "$LOG_FILE"
echo "Total groups   : ${#groups_created[@]}" >> "$LOG_FILE"
for grp in $(echo "${!groups_created[@]}" | tr ' ' '\n' | sort); do
  echo "Group: $grp" >> "$LOG_FILE"
done
