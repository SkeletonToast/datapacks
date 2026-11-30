scoreboard players operation @s generic_g = @s GameTime
$scoreboard players set #const.$(interval) value $(interval)
$scoreboard players operation @s generic_g %= #const.$(interval) value
$execute if score @s generic_g matches 0 run $(run)