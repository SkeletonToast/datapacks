execute unless score $run.recursions value matches 1.. run scoreboard players set #run.recursions value 0

$function parse:simple {score:"$run.recursions value",function:"$(function)"}

scoreboard players add $run.recursions value 1
$execute unless score $run.recursions value matches $(r).. run function run:recur_macro {function:"$(function)",r:$(r)}
$execute unless score $run.recursions value matches $(r).. run scoreboard players reset $run.recursions value