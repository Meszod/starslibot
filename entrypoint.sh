#!/bin/bash
set -e

# Railway MySQL plugin muhit o'zgaruvchilari
DB_HOST="${MYSQLHOST:-localhost}"
DB_PORT="${MYSQLPORT:-3306}"
DB_USER="${MYSQLUSER:-root}"
DB_PASS="${MYSQLPASSWORD:-}"
DB_NAME="${MYSQLDATABASE:-railway}"

echo "MySQL kutilmoqda: $DB_HOST:$DB_PORT ..."
for i in $(seq 1 30); do
  if mysqladmin ping -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASS" --ssl-mode=DISABLED --silent 2>/dev/null; then
    echo "MySQL tayyor."
    break
  fi
  sleep 2
done

# Sxemani faqat bir marta import qilish uchun belgi fayl
FLAG_FILE="/var/www/html/.schema_imported"
if [ ! -f "$FLAG_FILE" ]; then
  echo "mysql.sql import qilinmoqda..."
  mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASS" --ssl-mode=DISABLED "$DB_NAME" < /var/www/html/mysql.sql \
    && touch "$FLAG_FILE" \
    && echo "Sxema import qilindi." \
    || echo "OGOHLANTIRISH: mysql.sql import bo'lmadi (ehtimol jadvallar allaqachon bor)."
fi

exec apache2-foreground
