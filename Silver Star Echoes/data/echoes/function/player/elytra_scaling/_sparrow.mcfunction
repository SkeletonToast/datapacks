scoreboard players operation @s generic_m = @s sparrow.dash_charges_maximum

scoreboard players operation @s generic_a = @s Mind
scoreboard players operation @s generic_a /= #const.30 value
execute unless entity @s[level=1..] run return fail
scoreboard players operation @s sparrow.dash_charges_maximum += @s generic_a

execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash_charges > @s generic_m run xp add @s -10 points
execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash_charges > @s generic_m run function echoes:player/elytra_scaling/sprint_boost_particles
execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash_charges > @s generic_m at @s anchored eyes run playsound block.enchantment_table.use player @a[distance=.1..] ^ ^ ^3 1 0.8
execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash_charges > @s generic_m at @s anchored eyes run playsound block.enchantment_table.use player @s ^ ^ ^7 1 1.1
# execute as @s[scores={sparrow.is_dashing=1}] if score @s sparrow.dash_charges > @s generic_m at @s anchored eyes run playsound block.enchantment_table.use player @s ^ ^ ^10 1 0.8