#!/bin/bash

if [ -z "$1" ]; then
  echo "❗ Використання: $0 <шлях_до_директорії>"
  exit 1
fi

target_dir="$1"

if [ ! -d "$target_dir" ]; then
  echo "❌ Помилка: $target_dir не є директорією або не існує."
  exit 2
fi

echo "📂 Обробка вмісту директорії: $target_dir"
echo

for item in "$target_dir"/*; do

  [ -e "$item" ] || continue

  basename_item=$(basename "$item")

  if [ -d "$item" ]; then
    echo "📁 $basename_item є директорією."
  elif [ -f "$item" ]; then
    new_dir="${target_dir}/${basename_item}_dir"
    mkdir -p "$new_dir"
    mv "$item" "$new_dir/"
    echo "📦 Файл $basename_item переміщено у ${basename_item}_dir"
  else
    echo "⚙️ $basename_item — не файл і не директорія (пропущено)."
  fi
done
