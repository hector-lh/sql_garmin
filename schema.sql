CREATE TABLE `players` (
    `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `first_name` VARCHAR(20),
    `last_name` VARCHAR(20),
    -- 3 characters for the ISO alpha 3 standard
    `home_country` CHAR(3)
);