CREATE TABLE `players` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `first_name` VARCHAR(35) NOT NULL,
    `last_name` VARCHAR(50) NOT NULL,
    -- 3 characters for the ISO alpha 3 standard
    `home_country` CHAR(3) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `seasons` (
    -- Currently less than 100 seasons, tinyint provides space for 150 more seasons
    `id` TINYINT UNSIGNED AUTO_INCREMENT,
    `season` VARCHAR(9) NOT NULL,
    PRIMARY KEY(`id`)

);

CREATE TABLE `positions` (
    `id` TINYINT UNSIGNED AUTO_INCREMENT,
    -- 3 characters like cdm, rb, lwb
    `name` VARCHAR(3) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `conferences` (
    `id` TINYINT UNSIGNED AUTO_INCREMENT,
    `name` VARCHAR(10) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `schools` (
    -- Around 250 schools in NAIA. SMALLINT for schools that are no longer active
    `id` SMALLINT UNSIGNED AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL,
    `conference_id` TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`conference_id`) REFERENCES `conferences`(`id`)
);

CREATE TABLE `games` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `season_id` TINYINT UNSIGNED NOT NULL,
    `home_school_id` SMALLINT UNSIGNED NOT NULL,
    `away_school_id` SMALLINT UNSIGNED NOT NULL,
    `game_date` DATE,
    `home_goals` TINYINT UNSIGNED NOT NULL,
    `away_goals` TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`season_id`) REFERENCES `seasons`(`id`),
    FOREIGN KEY(`home_school_id`) REFERENCES `schools`(`id`),
    FOREIGN KEY(`away_school_id`) REFERENCES `schools`(`id`)
);

CREATE TABLE `player_seasons` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `player_id` INT UNSIGNED NOT NULL,
    `school_id` SMALLINT UNSIGNED NOT NULL,
    `season_id` TINYINT UNSIGNED NOT NULL,
    `position_id`TINYINT UNSIGNED NOT NULL,
    `class_year` ENUM('FR', 'SO', 'JR', 'SR') NOT NULL,
    `jersey` TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`player_id`) REFERENCES `players`(`id`),
    FOREIGN KEY(`school_id`) REFERENCES `schools`(`id`),
    FOREIGN KEY(`season_id`) REFERENCES `seasons`(`id`),
    FOREIGN KEY(`position_id`) REFERENCES `positions`(`id`)
);

CREATE TABLE `player_game_stats` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `player_season_id` INT UNSIGNED NOT NULL,
    `game_id` INT UNSIGNED NOT NULL,
    `minutes` TINYINT UNSIGNED NOT NULL,
    `goals` TINYINT UNSIGNED NOT NULL,
    `assists` TINYINT UNSIGNED NOT NULL,
    `shots` TINYINT UNSIGNED NOT NULL,
    `yellow_card` TINYINT UNSIGNED NOT NULL,
    `red_card` TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`player_season_id`) REFERENCES `player_seasons`(`id`),
    FOREIGN KEY(`game_id`) REFERENCES `games`(`id`)
);