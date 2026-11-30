scoreboard players operation $sparrow.schedule generic_a = $sparrow.schedule value
$scoreboard players set $sparrow.schedule generic_b $(interval)
scoreboard players operation $sparrow.schedule generic_a %= $sparrow.schedule generic_b
$execute if score $sparrow.schedule generic_a matches 0 run $(run)