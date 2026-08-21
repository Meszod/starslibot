<?php
header('Content-Type: text/plain; charset=utf-8');

$DB_SERVER = getenv("MYSQLHOST") ?: "localhost";
$DB_USERNAME = getenv("MYSQLUSER") ?: "root";
$DB_PASSWORD = getenv("MYSQLPASSWORD") ?: "";
$DB_NAME = getenv("MYSQLDATABASE") ?: "railway";
$DB_PORT = getenv("MYSQLPORT") ?: 3306;

echo "PHP versiya: " . phpversion() . "\n";
echo "DB_SERVER: $DB_SERVER\n";
echo "DB_USERNAME: $DB_USERNAME\n";
echo "DB_NAME: $DB_NAME\n";
echo "DB_PORT: $DB_PORT\n\n";

$connect = @mysqli_connect($DB_SERVER, $DB_USERNAME, $DB_PASSWORD, $DB_NAME, $DB_PORT);

if (!$connect) {
    echo "DB ULANISH XATOSI: " . mysqli_connect_error() . "\n";
} else {
    echo "DB ULANDI - OK\n";
}

echo "\n--- bug_log.txt oxirgi 50 qatori ---\n";
$logFile = __DIR__ . '/bug_log.txt';
if (file_exists($logFile)) {
    $lines = file($logFile);
    $last = array_slice($lines, -50);
    echo implode('', $last);
} else {
    echo "bug_log.txt topilmadi (hali xato yozilmagan)\n";
}

echo "\n--- Telegram getWebhookInfo ---\n";
$token = "8015440635:AAHiaFAh592G8-F6oKXHT3wpfxTq7B025l8";
$info = @file_get_contents("https://api.telegram.org/bot{$token}/getWebhookInfo");
echo $info ?: "So'rov muvaffaqiyatsiz\n";

echo "\n--- admin/kanal.txt mazmuni ---\n";
echo file_exists(__DIR__.'/admin/kanal.txt') ? file_get_contents(__DIR__.'/admin/kanal.txt') : "topilmadi";
echo "\n\n--- admin/kstatus.txt mazmuni ---\n";
echo file_exists(__DIR__.'/admin/kstatus.txt') ? file_get_contents(__DIR__.'/admin/kstatus.txt') : "topilmadi";

echo "\n\n--- getChatMember test (@starsli_channel, devid 8517530604) - CURL orqali ---\n";
$ch = curl_init("https://api.telegram.org/bot{$token}/getChatMember?chat_id=@starsli_channel&user_id=8517530604");
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
$res1 = curl_exec($ch);
$code1 = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);
echo "HTTP kod: $code1\n";
echo $res1 ?: "bo'sh javob\n";


echo "\n\n--- getChat test (@starsli_channel) - botning kanalga kirish huquqi ---\n";
$res2 = @file_get_contents("https://api.telegram.org/bot{$token}/getChat?chat_id=@starsli_channel");
echo $res2 ?: "So'rov muvaffaqiyatsiz\n";
