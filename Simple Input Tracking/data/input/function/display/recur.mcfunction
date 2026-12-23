scoreboard players add @s input.display.recur 1

# recursions
$execute if score @s input.display.recur matches 8 run title @s actionbar [$(title)]
# $execute if score @s input.display.recur matches 7 run function input:display/build {type:S,input:sprint,title:"$(title)"}
# $execute if score @s input.display.recur matches 6 run function input:display/build {type:C,input:sneak,title:"$(title)"}
# $execute if score @s input.display.recur matches 5 run function input:display/build {type:J,input:jump,title:"$(title)"}
# $execute if score @s input.display.recur matches 4 run function input:display/build {type:R,input:right,title:"$(title)"}
# $execute if score @s input.display.recur matches 3 run function input:display/build {type:L,input:left,title:"$(title)"}
# $execute if score @s input.display.recur matches 2 run function input:display/build {type:B,input:backward,title:"$(title)"}
# $execute if score @s input.display.recur matches 1 run function input:display/build {type:F,input:forward,title:"$(title)"}
$execute if score @s input.display.recur matches 7 run function input:display/build {type:Sprint,input:sprint,title:"$(title)"}
$execute if score @s input.display.recur matches 6 run function input:display/build {type:Sneak,input:sneak,title:"$(title)"}
$execute if score @s input.display.recur matches 5 run function input:display/build {type:Jump,input:jump,title:"$(title)"}
$execute if score @s input.display.recur matches 4 run function input:display/build {type:Right,input:right,title:"$(title)"}
$execute if score @s input.display.recur matches 3 run function input:display/build {type:Left,input:left,title:"$(title)"}
$execute if score @s input.display.recur matches 2 run function input:display/build {type:Backward,input:backward,title:"$(title)"}
$execute if score @s input.display.recur matches 1 run function input:display/build {type:Forward,input:forward,title:"$(title)"}
# $title @s actionbar [$(title)]