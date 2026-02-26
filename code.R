library(dplyr)
library(naniar)
library(ggplot2)
#data inspection
str(game)
head(game)
str(game_teams_stats)
head(game_teams_stats)
str(team_info)
head(team_info)

#cleaning data
var_game <- select(game, -venue, -home_rink_side_start, -venue_link, -venue_time_zone_id, -venue_time_zone_offset, -venue_time_zone_tz, -type)
str(var_game)
var_game_teams_stats <- select(game_teams_stats, -hits, -blocked, -HoA, -head_coach, -pim, -startRinkSide)
str(var_game_teams_stats)
var_team_info <- select(team_info, -link, -franchiseId)
str(var_team_info)

#missing values
colSums(is.na(var_game))
colSums(is.na(var_game_teams_stats))
colSums(is.na(var_team_info))
clean_game_teams_stats <- var_game_teams_stats[!is.na(var_game_teams_stats$faceOffWinPercentage), ]
clean_game_teams_stats <- select(clean_game_teams_stats, -powerPlayOpportunities, -powerPlayGoals, -giveaways, -takeaways)
clean_game_teams_stats <- clean_game_teams_stats[,c(1,2,3,7,5,6,4) ]
clean_game_teams_stats

#combining data take 2
main <- left_join(clean_game_teams_stats, var_team_info, by = "team_id")
main$name <- paste(main$shortName, main$teamName, sep = " ")
main <- select(main, -shortName, -teamName, -abbreviation, -team_id)
main <- main[, c(1,7,2,3,4,6,5)]
main <- mutate(main, outcome = 1*main$won)
main$type <- ifelse(main$won == TRUE, "Winner", "Loser")
main <- select(main, -won)
main <- main[, c(1,2,8,3,4,5,6,7)]
main <- main[main$faceOffWinPercentage != 0, ]
main


#statistical analysis

#visualisation

#1 
ggplot(main, aes(as.factor(outcome), faceOffWinPercentage, fill = as.factor(outcome))) +
  geom_boxplot() +
  labs(
    title = "Faceoff Win Percentage by Outcome",
    x = "Outcome (0 = Loss, 1 = Win)",
    y = "Faceoff Win Percentage",
    fill = "Outcome")

#2
ggplot(main, aes(faceOffWinPercentage, fill = as.factor(outcome))) +
  geom_histogram(position = "dodge", bins = 20, alpha = 0.7) +
  labs(
    title = "Distribution of Faceoff Win Percentage by Outcome",
    x = "Faceoff Win Percentage",
    y = "Count",
    fill = "Outcome")

#5
ggplot(main, aes(x = settled_in, fill = as.factor(outcome))) +
  geom_bar(position = "dodge") +
  labs(
    title = "Game Outcome by Settled_in Type",
    x = "Settled_in Type",
    y = "Count",
    fill = "Outcome")

#4
ggplot(main, aes(faceOffWinPercentage, color = as.factor(outcome), fill = as.factor(outcome))) +
  geom_density(alpha = 0.3) +
  labs(
    title = "Density of Faceoff Win Percentage",
    x = "Faceoff Win Percentage",
    y = "Density",
    fill = "Outcome",
    color = "Outcome")

#3
ggplot(main, aes(faceOffWinPercentage, shots, color = as.factor(outcome))) +
  geom_point(alpha = 0.7) +
  labs(
    title = "Faceoff Win Percentage vs Shots by Outcome",
    x = "Faceoff Win Percentage",
    y = "Shots",
    color = "Outcome")

#6 density s meanem
ggplot(main, aes(x = faceOffWinPercentage, color = as.factor(outcome), fill = as.factor(outcome))) +
  geom_density(alpha = 0.3) +
  geom_vline(data = aggregate(faceOffWinPercentage ~ outcome, data = main, mean),
             aes(xintercept = faceOffWinPercentage, color = as.factor(outcome)),
             linetype = "dashed", size = 1) +
  labs(
    title = "Density Plot of Faceoff Win Percentage by Outcome (with Mean)",
    x = "Faceoff Win Percentage",
    y = "Density",
    fill = "Outcome",
    color = "Outcome"
  )


#results

#winners
mean(main[main$outcome == 1, ]$faceOffWinPercentage)
median(main[main$outcome == 1, ]$faceOffWinPercentage)
quantile(main[main$outcome == 1, ]$faceOffWinPercentage, 0.25, na.rm = TRUE)
quantile(main[main$outcome == 1, ]$faceOffWinPercentage, 0.75, na.rm = TRUE)


#losers
mean(main[main$outcome == 0, ]$faceOffWinPercentage)
median(main[main$outcome == 0, ]$faceOffWinPercentage)
quantile(main[main$outcome == 0, ]$faceOffWinPercentage, 0.25, na.rm = TRUE)
quantile(main[main$outcome == 0, ]$faceOffWinPercentage, 0.75, na.rm = TRUE)


model <- glm(outcome ~ faceOffWinPercentage, data = main, family = binomial)
summary(model)

t.test(faceOffWinPercentage ~ outcome, data = main)
