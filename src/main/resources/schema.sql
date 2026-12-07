CREATE TABLE IF NOT EXISTS `user` (
    `userid` INT NOT NULL AUTO_INCREMENT,
    `username` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    `address` VARCHAR(255),
    `phonenumber` BIGINT,
    PRIMARY KEY (`userid`),
    UNIQUE KEY `uk_user_email` (`email`)
);

CREATE TABLE IF NOT EXISTS `game` (
    `gameid` INT NOT NULL AUTO_INCREMENT,
    `img` VARCHAR(255),
    `title` VARCHAR(255),
    `price` FLOAT NOT NULL,
    `platform` VARCHAR(100),
    PRIMARY KEY (`gameid`)
);

CREATE TABLE IF NOT EXISTS `cart` (
    `cartid` INT NOT NULL AUTO_INCREMENT,
    `gameid` INT NOT NULL,
    `userid` INT NOT NULL,
    PRIMARY KEY (`cartid`)
);

CREATE TABLE IF NOT EXISTS `wishlist` (
    `wishid` INT NOT NULL AUTO_INCREMENT,
    `gameid` INT NOT NULL,
    `userid` INT NOT NULL,
    PRIMARY KEY (`wishid`)
);

CREATE TABLE IF NOT EXISTS `purchase_order` (
    `orderid` INT NOT NULL AUTO_INCREMENT,
    `userid` INT NOT NULL,
    `total` FLOAT NOT NULL,
    `item_count` INT NOT NULL,
    `items_summary` VARCHAR(2000),
    `created_at` DATETIME(6) NOT NULL,
    PRIMARY KEY (`orderid`)
);
