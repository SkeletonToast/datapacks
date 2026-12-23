function raycast:internal/recur

# blocks
$execute unless block ~ ~ ~ #ss_lib:non_solid_blocks run return run function raycast:internal/return {run:"$(run)",type:1}

# particle
$execute unless score $raycast.lifetime value matches $(max_lifetime).. run $(particle)

# recursion / termination
$execute unless score $raycast.lifetime value matches $(max_lifetime).. positioned ^ ^ ^$(increment_distance) run return run function \
    raycast:block {particle:"$(particle)",increment_distance:"$(increment_distance)",max_lifetime:"$(max_lifetime)",run:"$(run)"}

# failure
return run function raycast:internal/return {run:"function null",type:0}