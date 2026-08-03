<?php
// Bu faylni bir marta brauzerda oching:
// https://SIZNING-RAILWAY-DOMENINGIZ/set_webhook.php
// Webhookni o'rnatgach, xavfsizlik uchun bu faylni serverdan o'chirib tashlang.

$token = "8015440635:AAF9OUx5rsacAy5KYBo1uChm_B2fYNKIKg8";
$domain = (isset($_SERVER['HTTPS']) ? "https://" : "http://") . $_SERVER['HTTP_HOST'];
$webhookUrl = $domain . "/stazgo.php";

$url = "https://api.telegram.org/bot{$token}/setWebhook?url=" . urlencode($webhookUrl);
$res = file_get_contents($url);

header('Content-Type: text/plain; charset=utf-8');
echo "Webhook manzili: $webhookUrl\n\n";
echo "Telegram javobi:\n$res\n";
