# $score, $append_position, $prepend_position, $prepend, $append, $function, $macros

# $execute if score $parse $(score) = $parse ssid run say swm $(score) $(function) $(macros)

scoreboard players set $parse parse_score_recursions -1
scoreboard players set $parse parse_score_append_position 0
scoreboard players set $parse parse_score_digits 0

    $scoreboard players operation $parse parse_score_input = $(score)

execute if score $parse parse_score_input matches ..-1 run scoreboard players set $parse.negative true 1
# scoreboard players operation $parse[tag=parse_score_negative] parse_score_input *= #const.-1 value
function math:absolute_value {score:"$parse parse_score_input"}

# digit counter initialization
    scoreboard players operation $parse generic_b = $parse parse_score_input
    # scoreboard players set @a digit_counter 0
    function math:digit_counter {input:"$parse generic_b",output:"$parse parse_score_digits"}

# setting prepend and append positions
$scoreboard players set $parse parse_score_append_position $(append_position)
$scoreboard players set $parse parse_score_prepend_position $(prepend_position)
# de-negatizing
    # prepend
    scoreboard players operation $parse[scores={parse_score_prepend_position=..-1}] parse_score_digits -= $parse parse_score_prepend_position
    scoreboard players set $parse[scores={parse_score_prepend_position=..-1}] parse_score_prepend_position 0

    # append
    execute if score $parse parse_score_append_position matches ..-1 run scoreboard players operation $parse parse_score_digits -= $parse parse_score_append_position
    execute if score $parse parse_score_append_position matches ..-1 run scoreboard players operation $parse generic_e = $parse parse_score_append_position
    execute if score $parse parse_score_append_position matches ..-1 run scoreboard players operation $parse generic_e *= #const.-1 value
    execute if score $parse parse_score_append_position matches ..-1 run scoreboard players set $parse generic_p 10
    execute if score $parse parse_score_append_position matches ..-1 run function math:power/score {base_score:"$parse generic_p",exponent_score:"$parse generic_e"}
    execute if score $parse parse_score_append_position matches ..-1 run scoreboard players operation $parse parse_score_input *= $parse generic_p
    execute if score $parse parse_score_append_position matches ..-1 run scoreboard players set $parse parse_score_append_position 0

# digit extension
    # append
    execute if score $parse parse_score_digits < $parse parse_score_append_position run scoreboard players operation $parse parse_score_digits = $parse parse_score_append_position

    # prepend
    execute if score $parse parse_score_digits < $parse parse_score_prepend_position run scoreboard players set $parse generic_p 10
    execute if score $parse parse_score_digits < $parse parse_score_prepend_position run scoreboard players operation $parse generic_e = $parse parse_score_prepend_position
    execute if score $parse parse_score_digits < $parse parse_score_prepend_position run scoreboard players operation $parse generic_e -= $parse parse_score_digits
    execute if score $parse parse_score_digits < $parse parse_score_prepend_position run function math:power/score {base_score:"$parse generic_p",exponent_score:"$parse generic_e"}
    execute if score $parse parse_score_digits < $parse parse_score_prepend_position run scoreboard players operation $parse parse_score_input *= $parse generic_p
    execute if score $parse parse_score_digits < $parse parse_score_prepend_position run scoreboard players operation $parse parse_score_digits = $parse parse_score_prepend_position

# prepend position
scoreboard players set $parse[scores={parse_score_prepend_position=0}] parse_score_prepend_position -1

execute if score $parse parse_score_append_position matches 0.. run scoreboard players operation $parse generic_a = $parse parse_score_digits
    execute if score $parse parse_score_append_position matches 0.. run scoreboard players operation $parse generic_a -= $parse parse_score_prepend_position
    execute if score $parse parse_score_append_position matches 0.. run scoreboard players operation $parse parse_score_prepend_position = $parse generic_a

$function parse:internal/increment {function:"$(function)",prepend:"$(prepend)",append:"$(append)",value:"",macros:"$(macros)"}