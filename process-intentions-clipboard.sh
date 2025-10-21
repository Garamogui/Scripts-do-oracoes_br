#!/bin/bash

cd ~/Documents/www/oracoes

# 1. Copy from clipboard
xsel -ob --clipboard > messages.txt

# 2. Process with your script
./process_prayer_intentions.py messages.txt > processed-messages.txt


# 3. Clean empty lines
sed '/^$/d' processed-messages.txt > processed-messages.txt.tmp && mv processed-messages.txt.tmp processed-messages.txt

# 4. Split the processed file by "&" and save each block in its own file
counter=1

awk -v RS='&' '{ print $0 }' processed-messages.txt | while IFS= read -r block; do
  # Trim leading/trailing whitespace from block (optional)
  # block=$(echo "$block" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
  
  # Skip empty blocks (optional)
  if [ -z "$block" ]; then
    continue
  fi

  filename="intention_${counter}.txt"
  echo "$block" > "$filename"
  echo "Saved block to $filename"

  # Open in neovim for review/editing
  nvim "$filename"

  # Optionally copy to clipboard after editing
  # xsel --clipboard --input < "$filename"
  cat "$filename"  | xclip -selection clipboard
  echo "Copied $filename to clipboard"

  # Optionally remove file after reviewing

  ((counter++))
done

echo "All intentions reviewed."
# 5. Clean up temporary files
#
rm intention_*.txt messages.txt processed-messages.txt
echo "Temporary files removed."
