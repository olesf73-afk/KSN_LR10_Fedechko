#!/usr/bin/env bash
# Лабораторна: дерево каталогів, файли, копіювання, перевірка email, пошук 404
# Виконав: Федечко Олесь, група КІ-406
set -euo pipefail
cd "$(dirname "$0")"
source ./config.env

ROOT="$SURNAME"

# 9. Дерево: AAA -> DEE/GR1, SEE, SSS/GR2
mkdir -p "$ROOT/DEE/GR1" "$ROOT/SEE" "$ROOT/SSS/GR2"
echo "$EMAIL" > "$ROOT/DEE/$FIRSTNAME.txt"
printf 'Group: %s\nDate: %s\n' "$GROUP" "$DATE" > "$ROOT/SSS/$SURNAME.txt"
echo "Дерево каталогів $ROOT:"
find "$ROOT" | sort

# 10. Копіювання файлів у кореневий каталог (AAA)
cp "$ROOT/DEE/$FIRSTNAME.txt" "$ROOT/SSS/$SURNAME.txt" "$ROOT/"
echo "Скопійовано у $ROOT/: $(ls "$ROOT"/*.txt | xargs -n1 basename | tr '\n' ' ')"

# 11. Перевірка email регулярним виразом
REGEX='^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
if grep -Eq "$REGEX" "$ROOT/DEE/$FIRSTNAME.txt"; then
  echo "Email коректний: $(cat "$ROOT/DEE/$FIRSTNAME.txt")"
else
  echo "Email некоректний: $(cat "$ROOT/DEE/$FIRSTNAME.txt")"
fi

# 13. Помилки 404 в Apache-логах
if [ -f "$LOGFILE" ]; then
  COUNT=$(grep -Ec 'HTTP/[0-9.]+" 404 ' "$LOGFILE" || true)
  echo "Кількість 404: $COUNT"
  echo "Перші 5 записів з кодом 404:"
  grep -E 'HTTP/[0-9.]+" 404 ' "$LOGFILE" | head -5 || true
else
  echo "Лог $LOGFILE не знайдено"
fi
