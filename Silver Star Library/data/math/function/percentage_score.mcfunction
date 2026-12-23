$scoreboard players operation $math generic_a = $(percentage)
$scoreboard players operation $(base) *= $math generic_a
$function math:divide/int {score:"$(base)",div:100}