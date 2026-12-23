function raycast:internal/recur

# blocks
$execute $(condition) block ~ ~ ~ $(block) run return run function raycast:internal/return {run:"$(run_block)",type:1}

# solid block collision
$execute if score $true true matches $(solid_block_collision) unless block ~ ~ ~ #ss_lib:non_solid_blocks run \
    return run function raycast:internal/return {run:"function null",type:-1}

# particle
$execute unless score $raycast.lifetime value matches $(max_lifetime).. run $(particle)

# entities
execute if score $raycast.lifetime value matches 1 if entity @s run function raycast:internal/entity_self_check with entity @s
$execute if score $raycast.lifetime value matches 1.. if entity @e[type=$(entity),dx=0,dy=0,dz=0] run return run function raycast:internal/return {run:"$(run_entity)",type:2}

# recursion / termination
$execute unless score $raycast.lifetime value matches $(max_lifetime).. positioned ^ ^ ^$(increment_distance) run return run function raycast:specific/either \
    {entity:"$(entity)",block:"$(block)",condition:"$(condition)",particle:"$(particle)", \
    increment_distance:"$(increment_distance)",max_lifetime:"$(max_lifetime)",run_block:"$(run_block)", \
    run_entity:"$(run_entity)",solid_block_collision:"$(solid_block_collision)"}

    # failure
    return run function raycast:internal/return {run:"function null",type:0}