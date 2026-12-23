$execute if score $math generic_e matches 0 run scoreboard players set $(base) 1
$execute if score $math generic_e matches ..-1 run scoreboard players set $(base) 0

$scoreboard players operation $math generic_b = @s $(base)
scoreboard players remove $math generic_e 1
$execute as @s[scores={generic_e=1..}] run function math:power/recur {base:"$(base)"}