scoreboard players add $raycast.lifetime value 1

function echoes:artifacts/missile_tome/raycast_particles

function raycast:internal/entity_self_check with entity @s
$execute as @s[scores={raycast_lifetime=1..}] if entity @e[type=!#ss_lib:not_alive,distance=..$(radius)] run function echoes:artifacts/missile_tome/hit
$execute as @s[scores={raycast_lifetime=1..}] if entity @e[type=!#ss_lib:not_alive,distance=..$(radius)] run return 1

execute unless block ~ ~ ~ #ss_lib:non_solid_blocks run execute positioned ^ ^ ^-2 run function echoes:artifacts/missile_tome/hit
execute unless block ~ ~ ~ #ss_lib:non_solid_blocks run scoreboard players set $raycast.lifetime value 0
execute unless block ~ ~ ~ #ss_lib:non_solid_blocks run return 1

$execute as @s[scores={raycast_lifetime=$(max_lifetime)..}] run function echoes:artifacts/missile_tome/hit

$execute unless score $raycast.lifetime value matches $(max_lifetime).. positioned ^ ^ ^1 run function echoes:artifacts/missile_tome/raycast {max_lifetime:"$(max_lifetime)","radius":"$(radius)"}
$execute as @s[scores={raycast_lifetime=$(max_lifetime)..}] run scoreboard players set $raycast.lifetime value 0
$execute as @s[scores={raycast_lifetime=$(max_lifetime)..}] run return fail