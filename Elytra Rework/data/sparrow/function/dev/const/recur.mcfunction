$scoreboard players set #const.$(value) value $(value)
$execute if score #sparrow.const value matches $(limit).. run return fail
scoreboard players add #sparrow.const value 1
execute store result storage sparrow:const value int 1 run scoreboard players get #sparrow.const value
function sparrow:dev/const/recur with storage sparrow:const