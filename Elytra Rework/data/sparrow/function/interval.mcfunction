scoreboard players operation @s generic_a = $sparrow.schedule value
$scoreboard players set @s generic_b $(interval)
scoreboard players operation @s generic_a %= @s generic_b
$execute as @s[scores={generic_a=0}] run $(run)