scoreboard players operation $ssl.global generic_a = $ssl.global GameTime
$scoreboard players set #const.$(interval) value $(interval)
$scoreboard players operation $ssl.global generic_a %= #const.$(interval) value
$execute if score $ssl.global generic_a matches 0 run $(run)