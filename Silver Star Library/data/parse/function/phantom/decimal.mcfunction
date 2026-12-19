# $execute store result storage parse:decimal value double $(scale) run scoreboard players get $(target) $(score)
# $function $(function) with storage parse:decimal
# data remove storage parse:decimal value
$function parse:decimal {score:"$(target) $(score)",scale:$(scale),function:"$(function)"}