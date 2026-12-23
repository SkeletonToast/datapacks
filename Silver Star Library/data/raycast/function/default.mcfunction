function raycast:internal/recur

# solid block collision
$execute unless block ~ ~ ~ #ss_lib:non_solid_blocks run function raycast:internal/return {run:"$(run)",type:1}

# particle
$execute unless score $raycast.lifetime value matches $(max_lifetime).. run $(particle)

# recursion
$execute unless score $raycast.lifetime value matches $(max_lifetime).. positioned ^ ^ ^$(increment_distance) run return run function ss_lib:raycast \
    {"particle":"$(particle)",increment_distance:"$(increment_distance)",max_lifetime:"$(max_lifetime)","run":"$(run)"}

# completion
$return run function raycast:internal/return {run:"$(run)",type:1}