scoreboard players set $math.return value 0

$execute unless predicate {"type":"minecraft:random_chance","chance":$(value)} run return fail
scoreboard players set $math.return value 1
$return run $(run)