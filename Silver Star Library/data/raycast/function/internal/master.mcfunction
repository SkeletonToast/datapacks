function raycast:internal/recur

# blocks
$execute if score $true true matches $(b_check) $(b_condition) block ~ ~ ~ $(b) run return run function raycast:internal/return {run:"$(b_run)",type:1}

# solid block collision
$execute if score $true true matches $(collision) unless block ~ ~ ~ #ss_lib:non_solid_blocks run \
    return run function raycast:internal/return {run:"function null",type:-1}

# particle
$execute unless score $raycast.lifetime value matches $(max).. run $(p)

# entities
$execute if score $true true matches $(e_check) if score $raycast.lifetime value matches 1 if entity @s run function raycast:internal/entity_self_check with entity @s
$execute if score $true true matches $(e_check) if score $raycast.lifetime value matches 1.. if entity @e[type=$(e),dx=0,dy=0,dz=0] run return run function raycast:internal/return {run:"$(e_run)",type:2}

# recursion / termination
$execute unless score $raycast.lifetime value matches $(max).. positioned ^ ^ ^$(distance) run return run function raycast:internal/raycast \
    {e:"$(e)",b:"$(b)",p:"$(p)",b_condition:"$(b_condition)", \
    e_check:"$(e_check)",b_check:"$(b_check)", \
    e_run:"$(e_run)",t_run:$(t_run),b_run:"$(b_run)", \
    distance:"$(distance)",max:"$(max)",collision:$(collision)}

    $$(t_run)

    # failure
    return run function raycast:internal/return {run:"function null",type:0}