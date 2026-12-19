$scoreboard players operation $math generic_a = $(score)
scoreboard players operation $math generic_a %= #const.2 value
$scoreboard players operation $(score) $(sign)= $math generic_a
scoreboard players reset $math generic_a