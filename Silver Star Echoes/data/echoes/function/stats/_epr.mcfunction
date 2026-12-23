execute as @a[scores={Mind=..50}] run scoreboard players operation @s ss_epr.teleport_distance = @s Mind
scoreboard players set @a[scores={Mind=50..}] ss_epr.teleport_distance 50
