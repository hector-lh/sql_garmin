# Design Document

By Hector Lopez

Video overview: <URL HERE>

## Scope

This database stores the statistics of men soccer players from The
National Association of Intercollegiate Athletics (NAIA). It has two 
main goals
-**Active player tracking**: Record game-by-game and season performances
from curent players including their school and game stats. 
-**Historical comparison**: Allow retrieving data from past seasons
to compare perfomances over time.

* **Schools** The NAIA institutions that have a men's soccer team
* **Players** Individual athletes information and stats
* **Positions** Soccer positions used to classify players
* **Seasons** Individueal competitive semester (e.g., Fall 2024)
* **Player_Seasons** Link between a specific season and a player
* **Games** Matches between two schools
* **Player_Game_Stats** Stats of a player for a specific game

-**Out of the scope** The database does not track injuries, goalkeeper specific stats, NCAA players, women's soccer players. 

## Functional Requirements

-Add, update and remove records for players, seasons, schools, and games.
-Track a player's history in the NAIA conference
-Log individual player performance for each game
-Query seasons totals for any player or team
-Compare all time players and or by season

What is beyond the requirements scope
-Get rael time data for games
-Handle financial data such as scholarships
-Manage user accounts

## Representation

### Entities

In this section you should answer the following questions:

* Which entities will you choose to represent in your database?
* What attributes will those entities have?
* Why did you choose the types you did?
* Why did you choose the constraints you did?

### Relationships

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.

## Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?

## Limitations

In this section you should answer the following questions:

* What are the limitations of your design?
* What might your database not be able to represent very well?
