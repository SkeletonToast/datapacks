$scoreboard players operation $math generic_a = $(score)
$scoreboard players set $math generic_b $(max_value)
$execute if score $math generic_a >= $math generic_b run $(run)
execute if score $math generic_a >= $math generic_b run return fail

scoreboard players operation $math generic_a *= #const.1000 value
    # remember #const.1000 is defined by default
scoreboard players operation $math generic_a /= $math generic_b

$function parse:macros/decimal {score:"$math generic_a",function:"math:chance/percentage",scale:0.001,macros:"run:'$(run)'"}