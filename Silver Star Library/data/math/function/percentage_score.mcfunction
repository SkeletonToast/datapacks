$scoreboard players operation $math generic_a = $(percentage_score)
$scoreboard players operation $(base_score) *= $math generic_a
$function math:divide/int {score:"$(base_score)",div:100}