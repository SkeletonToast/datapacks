$scoreboard players operation $math generic_a = $(score)
$scoreboard players operation $math generic_b = $(round)
scoreboard players operation $math generic_a %= $math generic_b

# round
$execute if score $math generic_a matches 1.. run scoreboard players operation $(score) += $math generic_b
$execute if score $math generic_a matches 1.. run scoreboard players operation $(score) -= $math generic_a