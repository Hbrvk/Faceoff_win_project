# NHL Game Analysis: Faceoff Win Percentage vs. Game Outcome

### About This Project
I am uploading it as a look back at where my data journey started. The goal of this beginner project was to practice data cleaning, visualization, and basic statistical testing to see if there is a relationship between a team's faceoff win percentage and whether they win or lose the game.

### Data Source
The data used in this project is from the **NHL Game Data** dataset, originally compiled by Martin Ellis and available on Kaggle. https://www.kaggle.com/datasets/martinellis/nhl-game-data

### Project Contents
* **`code.R`**: The main R script containing all the logic for this project.
* **`ER_Diagram.jpeg`**: An Entity-Relationship diagram I referenced to understand how the various database tables (like `game`, `game_teams_stats`, and `team_info`) connect to one another.

### What the Code Does
The script walks through a standard data analysis pipeline:
* **Data Cleaning:** Removes unnecessary columns (like venue details and coach names) and handles missing values.
* **Data Transformation:** Merges team information with game statistics using `left_join` and creates a binary outcome variable (1 for a win, 0 for a loss).
* **Visualization:** Uses `ggplot2` to create boxplots, histograms, and density plots comparing faceoff win percentages between winning and losing teams.
* **Statistical Analysis:** Runs a logistic regression model (`glm`) and a T-test to determine if the difference in faceoff win percentages is statistically significant.

### Technologies Used
* **Language:** R
* **Libraries:** `dplyr` (data manipulation), `ggplot2` (visualization), `naniar` (missing data handling)

> **Note:** This README was drafted with AI assistance based on my input.