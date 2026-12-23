scoreboard players add $raycast.lifetime value 1

particle large_smoke ~ ~ ~ 0 0 0 0 1 normal @a
particle small_flame ~ ~ ~ 0.2 0.2 0.2 0 2 normal @a

function raycast:internal/entity_self_check with entity @s
$execute as @s[scores={raycast_lifetime=1..}] if entity @e[type=!#ss_lib:not_alive,dx=0,dy=0,dz=0] run $(run)
execute as @s[scores={raycast_lifetime=1..}] if entity @e[type=!#ss_lib:not_alive,dx=0,dy=0,dz=0] run return 1

# $execute as @s[scores={raycast_lifetime=1..}] if entity @e[tag=!ShotgunFired,type=!#ss_lib:not_alive,dx=1,dy=1,dz=1] run $(run)
# execute as @s[scores={raycast_lifetime=1..}] if entity @e[tag=!ShotgunFired,type=!#ss_lib:not_alive,dx=1,dy=1,dz=1] run return 1
# $execute as @s[scores={raycast_lifetime=1..}] if entity @e[tag=!ShotgunFired,type=!#ss_lib:not_alive,dx=-1,dy=-1,dz=-1] run $(run)
# execute as @s[scores={raycast_lifetime=1..}] if entity @e[tag=!ShotgunFired,type=!#ss_lib:not_alive,dx=-1,dy=-1,dz=-1] run return 1

$execute unless block ~ ~ ~ #ss_lib:non_solid_blocks run $(run)
execute unless block ~ ~ ~ #ss_lib:non_solid_blocks run return 1

$execute unless score $raycast.lifetime value matches $(max_lifetime).. positioned ^ ^ ^0.25 run function ss_armory:properties/guns/shotgun/raycast {max_lifetime:"$(max_lifetime)","run":"$(run)","run":"$(run)","solid_block_collision":"$(solid_block_collision)"}
$execute as @s[scores={raycast_lifetime=$(max_lifetime)..}] run $(run)
$execute as @s[scores={raycast_lifetime=$(max_lifetime)..}] run scoreboard players set $raycast.lifetime value 0
$execute as @s[scores={raycast_lifetime=$(max_lifetime)..}] run return fail