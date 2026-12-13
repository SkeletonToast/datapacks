scoreboard players set #sparrow.const value 0
execute store result storage sparrow:const value int 1 run scoreboard players get #sparrow.const value
$data modify storage sparrow:const limit set value $(limit)
function sparrow:dev/const/recur with storage sparrow:const
scoreboard players reset #sparrow.const value
data remove storage sparrow:const value
data remove storage sparrow:const limit