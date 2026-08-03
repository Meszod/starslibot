# Starsli.uz bot — Railway'ga o'rnatish

## Nima o'zgartirildi
- Bot tokeni: sizning tokeningiz (`8015440635:...`) yozildi
- Admin ID: `8517530604`, admin user: `@sltnvv_de`
- Support/kanal matnlari: `@XorazmSecurity`, `@starsli_channel`
- Eski sotuvchining "super-admin" backdoor ID'si (`8846971007`) butunlay sizning ID'ingizga almashtirildi
- CheckCard va Fragment kalitlari **hozircha default (sotuvchiniki)** qoldirildi — o'zingiznikini olganingizda `set/fragment_api_key.txt`, yoki `stazgo.php` dagi `$checkcard_shop_id` / `$checkcard_api_key` ni almashtiring
- DB sozlamalari Railway MySQL plugin muhit o'zgaruvchilaridan (`MYSQLHOST`, `MYSQLUSER`, `MYSQLPASSWORD`, `MYSQLDATABASE`, `MYSQLPORT`) o'qiydigan qilib o'zgartirildi
- `Dockerfile`, `entrypoint.sh`, `railway.json` — Railway uchun qo'shildi (birinchi ishga tushishda `mysql.sql` avtomatik import bo'ladi)

## O'rnatish qadamlari

1. **Railway'da yangi loyiha oching** → "Deploy from GitHub repo" yoki "Empty project" → shu papkani (yoki repo'ni) ulang.
2. Loyihaga **MySQL** plugin qo'shing (Railway dashboard → "+ New" → "Database" → "MySQL"). Railway avtomatik `MYSQLHOST`, `MYSQLUSER`, `MYSQLPASSWORD`, `MYSQLDATABASE`, `MYSQLPORT` o'zgaruvchilarini yaratadi va ularni service'ingizga ulash mumkin (Variables bo'limida "Reference" qilib qo'shing).
3. Deploy tugagach, Railway sizga domen beradi (masalan `starsli-bot-production.up.railway.app`).
4. Brauzerda oching: `https://SIZNING-DOMEN/set_webhook.php` — bu Telegram webhookni avtomatik o'rnatadi.
5. Webhook o'rnatilgach, **`set_webhook.php` faylini serverdan o'chiring** (xavfsizlik uchun — ichida tokeningiz bor).
6. Botga `/start` yozib tekshiring, so'ng admin ID (`8517530604`) bilan admin panelga kiring.

## Muhim eslatma
- Fragment va raqam-ijara (pixsim.uz) kalitlari hali sotuvchiniki — ishlatilsa, to'lovlar/hisob ular tomonga borishi mumkin. Bularni almashtirguningizcha o'sha funksiyalarni o'chirib qo'yishni maslahat beraman.
- `mysql.sql` faqat qo'shimcha (manual to'lov) jadvallarini o'z ichiga oladi — asosiy jadvallar botning birinchi ishga tushishida o'zi yaratilishi kerak (kodni tekshirib chiqqan holda, agar asosiy jadval yaratish kodi topilmasa, xabar bering, to'liq sxema tuzib beraman).
