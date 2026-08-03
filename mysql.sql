-- Manual Payment Tables
CREATE TABLE IF NOT EXISTS `manual_payment_cards` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `card_number` varchar(50) NOT NULL,
    `owner` varchar(100) NOT NULL,
    `note` text DEFAULT NULL,
    `status` enum('active','disabled','deleted') NOT NULL DEFAULT 'active',
    `created_at` datetime NOT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `manual_payment_temp` (
    `user_id` bigint(20) NOT NULL,
    `card_number` varchar(50) DEFAULT NULL,
    `owner` varchar(100) DEFAULT NULL,
    PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `manual_payments` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `user_id` bigint(20) NOT NULL,
    `card_id` int(11) NOT NULL,
    `amount` bigint(20) NOT NULL,
    `status` enum('pending','review','approved','rejected') NOT NULL DEFAULT 'pending',
    `proof_chat_id` bigint(20) DEFAULT NULL,
    `proof_message_id` bigint(20) DEFAULT NULL,
    `admin_id` bigint(20) DEFAULT NULL,
    `created_at` datetime NOT NULL,
    `checked_at` datetime DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_status` (`status`),
    KEY `idx_card_id` (`card_id`),
    KEY `idx_created_at` (`created_at`),
    CONSTRAINT `fk_manual_payments_card` FOREIGN KEY (`card_id`) REFERENCES `manual_payment_cards` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `transaction_log` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `user_id` bigint(20) NOT NULL,
    `type` varchar(50) NOT NULL,
    `amount` bigint(20) NOT NULL,
    `payment_id` int(11) DEFAULT NULL,
    `created_at` datetime NOT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_type` (`type`),
    KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;