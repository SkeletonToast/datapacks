$function math:round/score {score:"$(score)",round:$(div)}

# reduction
$scoreboard players set $math generic_a $(div)
$scoreboard players operation $(score) /= $math generic_a