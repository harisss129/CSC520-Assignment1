#!/bin/bash

BASE=~/linux_assignment

echo "Creating folders..."
mkdir -p "$BASE/Images"
mkdir -p "$BASE/Documents"
mkdir -p "$BASE/Others"
echo "Done creating folders!"

echo ""
echo "Moving files to Documents/..."
moved_docs=0
for file in "$BASE/documents"/*.txt "$BASE/documents"/*.md "$BASE/documents"/*.pdf; do
  [ -f "$file" ] || continue
  mv "$file" "$BASE/Documents/"
  echo "  Moved: $(basename $file)"
  ((moved_docs++))
done

echo ""
echo "Moving files to Others/..."
moved_others=0
for file in "$BASE/documents"/*.csv "$BASE/documents"/*.conf; do
  [ -f "$file" ] || continue
  mv "$file" "$BASE/Others/"
  echo "  Moved: $(basename $file)"
  ((moved_others++))
done

echo ""
echo "============================================"
echo "  Summary"
echo "  Files moved to Documents/ : $moved_docs"
echo "  Files moved to Others/    : $moved_others"
echo "  Total files moved         : $((moved_docs + moved_others))"
echo "============================================"
