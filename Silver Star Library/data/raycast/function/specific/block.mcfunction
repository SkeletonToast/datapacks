function raycast:internal/recur

# blocks
$execute if block ~ ~ ~ $(block) run return run function raycast:internal/return {run:"$(run)",type:1}

# solid block collision
$execute if score $true true matches $(solid_block_collision) unless block ~ ~ ~ #ss_lib:non_solid_blocks run \
    return run function raycast:internal/return {run:"function null",type:-1}

$execute unless score $raycast.lifetime value matches $(max_lifetime).. run $(particle)

# recursion / termination
$execute unless score $raycast.lifetime value matches $(max_lifetime).. positioned ^ ^ ^$(increment_distance) run return run function raycast:specific/block {block:"$(block)",particle:"$(particle)",increment_distance:"$(increment_distance)",max_lifetime:"$(max_lifetime)",run:"$(run)",solid_block_collision:"$(solid_block_collision)"}

# expiration
return run function raycast:internal/return {run:"function null",type:0}