scoreboard players set $math.return value 0

$scoreboard players operation $math generic_a = $(score)
$scoreboard players operation $math generic_b = $(max_score)

# auto-failure
execute if score $math generic_a matches ..0 run return fail

# auto-success
execute if score $math generic_a >= $math generic_b run scoreboard players set $math.return value 1
$execute if score $math generic_a >= $math generic_b run return run $(run)

execute store result storage math:chance numerator float 1 run scoreboard players get $math generic_a
execute store result storage math:chance denominator float 1 run scoreboard players get $math generic_b

execute if predicate math:chance run return fail
scoreboard players set $math.return value 1
$return run $(run)