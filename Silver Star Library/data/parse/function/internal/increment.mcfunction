# calculating
scoreboard players operation $parse generic_b = $parse parse_score_input
scoreboard players operation $parse generic_b %= #const.10 value
scoreboard players operation $parse parse_score_input /= #const.10 value

scoreboard players add $parse parse_score_recursions 1

# finalize - nonnegative
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    unless score $parse parse_score_prepend_position matches -1 \
    unless score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 0 \
    run return run function $(function) {value:"$(value)",$(macros)}
    
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    unless score $parse parse_score_prepend_position matches -1 \
    if score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 0 \
    run return run function $(function) {value:"$(append)$(value)",$(macros)}
    
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    if score $parse parse_score_prepend_position matches -1 \
    unless score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 0 \
    run return run function $(function) {value:"$(prepend)$(value)",$(macros)}
    
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    if score $parse parse_score_prepend_position matches -1 \
    if score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 0 \
    run return run function $(function) {value:"$(prepend)$(append)$(value)",$(macros)}

# finalize - negative
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    unless score $parse parse_score_prepend_position matches -1 \
    unless score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 1 \
    run return run function $(function) {value:"-$(value)",$(macros)}
    
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    unless score $parse parse_score_prepend_position matches -1 \
    if score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 1 \
    run return run function $(function) {value:"-$(append)$(value)",$(macros)}
    
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    if score $parse parse_score_prepend_position matches -1 \
    unless score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 1 \
    run return run function $(function) {value:"$(prepend)-$(value)",$(macros)}
    
$execute if score $parse parse_score_recursions = $parse parse_score_digits \
    if score $parse parse_score_prepend_position matches -1 \
    if score $parse parse_score_append_position = $parse parse_score_digits \
    if score $parse.negative true matches 1 \
    run return run function $(function) {value:"$(prepend)-$(append)$(value)",$(macros)}

# recur
$execute unless score $parse parse_score_recursions = $parse parse_score_digits \
    unless score $parse parse_score_recursions = $parse parse_score_append_position \
    unless score $parse parse_score_recursions = $parse parse_score_prepend_position \
    run return run function parse:internal/recur {function:"$(function)",prepend:"$(prepend)",append:"$(append)",value:"$(value)",macros:"$(macros)"}

$execute unless score $parse parse_score_recursions = $parse parse_score_digits \
    unless score $parse parse_score_recursions = $parse parse_score_append_position \
    if score $parse parse_score_recursions = $parse parse_score_prepend_position \
    run return run function parse:internal/recur {function:"$(function)",prepend:"$(prepend)",append:"$(append)",value:"$(prepend)$(value)",macros:"$(macros)"}

$execute unless score $parse parse_score_recursions = $parse parse_score_digits \
    if score $parse parse_score_recursions = $parse parse_score_append_position \
    unless score $parse parse_score_recursions = $parse parse_score_prepend_position \
    run return run function parse:internal/recur {function:"$(function)",prepend:"$(prepend)",append:"$(append)",value:"$(append)$(value)",macros:"$(macros)"}

$execute unless score $parse parse_score_recursions = $parse parse_score_digits \
    if score $parse parse_score_recursions = $parse parse_score_append_position \
    if score $parse parse_score_recursions = $parse parse_score_prepend_position \
    run return run function parse:internal/recur {function:"$(function)",prepend:"$(prepend)",append:"$(append)",value:"$(prepend)$(append)$(value)",macros:"$(macros)"}