# Design Document

By Hector Lopez

Video overview: <https://youtu.be/UDwdz8znulc>

## Scope

This database stores the statistics of men soccer players from The
National Association of Intercollegiate Athletics (NAIA). It has two 
main goals
- **Active player tracking**: Record game-by-game and season performances
from curent players including their school and game stats. 
- **Historical comparison**: Allow retrieving data from past seasons
to compare perfomances over time.

- **Schools** The NAIA institutions that have a men's soccer team
- **Players** Individual athletes information and stats
- **Positions** Soccer positions used to classify players
- **Seasons** Individueal competitive semester (e.g., Fall 2024)
- **Player_Seasons** Link between a specific season and a player
- **Games** Matches between two schools
- **Player_Game_Stats** Stats of a player for a specific game

- **Out of the scope** The database does not track injuries, goalkeeper specific stats, NCAA players, women's soccer players.

## Functional Requirements

- Add, update and remove records for players, seasons, schools, and games.
- Track a player's history in the NAIA conference
- Log individual player performance for each game
- Query seasons totals for any player or team
- Compare all time players and or by season

What is beyond the requirements scope
- Get rael time data for games
- Handle financial data such as scholarships
- Manage user accounts

## Representation

### Entities

**Players:**

- `id` Identification for number for every player that ever played in the 
NAIA men's soccer league. It will be a big int, the primary key and
`AUTOINCREMENT`.
- `first_name` is the first name of the player and is a string type.
- `last_name` is the last name of the player and is a string type.
- `home_country`is the country of the nationality of the player. It is a 
string datatype of 3 characters. It follows the [ISO 3166-1 alpha-3](https://en.wikipedia.org/wiki/List_of_ISO_3166_country_codes)
standard. 

**Player_seasons:**

- `id` Identification number and primary key for an specific season of one player.
- `player_id` Foreign key that references the `players` table to identify
an specific player.
- `school_id` Foreign key that references the `schools` table to identify 
the school the player was enrolled for that specic season.
- `season_id` Foreign key that references the `seasons` table to identify
what season this stats are from.
- `position_id` Foreign key that references the `positions` table to
associate the player with an specific position during that season.
- `class_year` What year is the athlete associated with such as `FR` for
freshman year, `SO` for sophmore, `JR` for junior, and `SR` for senior. Any player that has
played more than 3 years will be marked as a senior, even if they are super seniors.
- `jersey` What number the player used during that specific season.

**Seasons:**

- `id` The primary key to identify each season.
- `season` A `str` data type with the structure semester_year such as 
`fall_2024`.

**Positions:**

- `id` The primary key to identidy each position.
- `name` A str to identify every position of maximum 3 characters such as 
`cb` for centerback or `cdm` for central defensive midfilder.

**Player_Game_Stats:**

- `id` Primary key to identify the stats for a game of an specific player.
- `player_season_id` Foreign key that references the `player_season` table
to identify the season and player that the game information belongs to.
- `game_id` Foreign key that references the `games` table to identify the
specific game that the stats are taken from.
- `minutes` An integer data type with the ammount of minutes that a player played that game. Maximum 120 if he played the full game with over
time.
- `goals` The ammount of goals the player scored.
- `assists` The ammount of assists the player provided.
- `shots` The ammount of shots the played shot.
- `yellow_card` Whether or not a player received a yellow card.
- `red_card` Whether or not a player receive a red card.

**Games:**

- `id` Primary key to identify a game.
- `season_id` Foreign key that the references the `seasons` table which
tells in what season the game happened.
- `home_school_id` Foreign key that references the `schools` table and 
points to the id of the home school. 
- `away_school_id` Foreign key that references the `schools` table and 
points to the id of the away school.
- `game_date` Date data type that indicates the day the game was played.
- `home_goals` An integer with the ammount of goals the home school scored.
- `away_goals` An integer with the ammount of goals the away school scored.

**Schools:**

- `id` Primary to identify the school. There are around 240 active schools in the NAIA
division. I used a SMALLINT instead of a TINYINT because there are some schools that not
longer exist but they still need to have their records.
- `name` The official name of the school. I used VARCHAR(50) to have enough space for the 
names of some schools that are quite long (e.g. University of Health Sciences and Pharmacy in St. Louis[c]).
- `conference_id` Foreign key that references the `conferences` table to 
see what conference is the school part of.

**Conferences:**

- `id` Primary key to identify the conference.
- `name` An sting data type with name of the conference such as `KCAC`.

### Relationships

![Database_design](diagram.jpg)


**Descriptions:**
- There can be only one position for the season of one player.
- A player season takes the data of all the games in one season (fall_2024).
- One player season relates to only one player.
- A player games are related to only one game.
- Each game belongs to a unique season.
- A school have many game and is afiliated to only one conference.
- One player can have cero or many seasons.
- Each player_game_stats store the data from a game for each player that participated in it.
- A season is associated with multiple games and each game have info from the home and the away team respectively.

## Optimizations

### Indexes

- `season_player_index`: This index help look for the record of one player 
for a specific season.
- Indexes to search for the record of a school in a specific season:
    - `school_home_season_index`: Index for when the school plays home in a 
    specific season.
    - `school_away_season_index`: Index fot when the school plays away in a 
    specific season.

### Views

- `player_career_totals`: View to see the stats of a specific player thorught 
all his NAIA career.

- `game_results`: Helps visualize the game results joining the school and 
seasons tables to the games tables, in order to display the strings rather 
than the ids. 

## Limitations

- `class_year` is and ENUM of `FR/SO/JR/SR` only. NAIA has players with
redshirt years or grad students. Especially post-COVID with the elegibility
extensions. Those players will not be correctly identified. Any player with
more than 3 years in University will be marked as SR. 
- Schools that are part of a conference now might have been part of another
conference in the past. This is specially problematic for all time 
records.
- The is no goalkeeper specific stats: `player_game_stats` does not have
columns like `clean_sheet` or `saves`. So keepers cannot be compared with
relevant stats for their position.