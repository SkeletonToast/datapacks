function input:track_input {input:forward}
function input:track_input {input:backward}
function input:track_input {input:left}
function input:track_input {input:right}
function input:track_input {input:jump}
function input:track_input {input:sneak}
function input:track_input {input:sprint}

execute as @a[scores={input.display=..-1}] run function input:display/_main
execute as @a[scores={input.display=1..}] run function input:display/_main
execute as @a unless score @s input.display matches ..0 run scoreboard players set @s input.display 0