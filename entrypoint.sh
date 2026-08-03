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
  if mysqladmin ping -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASS" --skip-ssl --silent 2>/dev/null; then
    echo "MySQL tayyor."
    break
  fi
  sleep 2
done

# Sxemani faqat bir marta import qilish uchun belgi fayl
FLAG_FILE="/var/www/html/.schema_imported"
if [ ! -f "$FLAG_FILE" ]; then
  echo "mysql.sql import qilinmoqda..."
  mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASS" --skip-ssl "$DB_NAME" < /var/www/html/mysql.sql \
    && touch "$FLAG_FILE" \
    && echo "Sxema import qilindi." \
    || echo "OGOHLANTIRISH: mysql.sql import bo'lmadi (ehtimol jadvallar allaqachon bor)."
fi

# Apache ishga tushishidan oldin faqat mpm_prefork qolishini
# majburan ta'minlaymiz (Railway runtime muhitida modul holati
# ba'zan tiklanib qoladi, shuning uchun buni shu yerda ham qaytaramiz)
a2dismod mpm_event mpm_worker 2>/dev/null || true
rm -f /etc/apache2/mods-enabled/mpm_event.* /etc/apache2/mods-enabled/mpm_worker.* 2>/dev/null || true
a2enmod mpm_prefork 2>/dev/null || true

exec apache2-foreground
