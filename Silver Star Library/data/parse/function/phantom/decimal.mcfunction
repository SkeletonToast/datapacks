# $execute store result storage parse:decimal value double $(scale) run scoreboard players get $(target) $(score)
# $return run function $(function) with storage parse:decimal
# data remove storage parse:decimal value
$return run function parse:decimal {score:"$(target) $(score)",scale:$(scale),function:"$(function)"}