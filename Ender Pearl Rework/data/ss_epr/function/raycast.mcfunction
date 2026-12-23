scoreboard players add $raycast.lifetime value 1

particle minecraft:reverse_portal ~ ~ ~
particle minecraft:dragon_breath ~ ~ ~ 0.1 0.1 0.1 0 1 normal

execute unless block ~ ~ ~ #ss_epr:nonsolidblocks run scoreboard players operation $raycast.lifetime value = @s ss_epr.teleport_distance
# execute unless block ~ ~ ~ #ss_epr:nonsolidblocks run scoreboard players add $raycast.lifetime value 1

execute unless score $raycast.lifetime value >= @s ss_epr.teleport_distance positioned ^ ^ ^0.5 run function ss_epr:raycast
execute if score $raycast.lifetime value = @s ss_epr.teleport_distance run function ss_epr:teleport
# execute if score $raycast.lifetime value > @s ss_epr.teleport_distance positioned ^ ^ ^-0.25 run function ss_epr:teleport
execute if score $raycast.lifetime value >= @s ss_epr.teleport_distance run scoreboard players set $raycast.lifetime value 0