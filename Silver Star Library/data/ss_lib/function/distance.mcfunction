$function ss_lib:fetch/coordinates_precise {s:"@s",scale:"$(scale)"}
$function ss_lib:fetch/coordinates_precise {s:"$(target)",scale:"$(scale)"}

$data modify storage ss_lib:distance scale set compute default float {type:"div",left:{type:"constant",value:1},right:{type:"constant",value:$(scale)}}

# calculating x delta
scoreboard players operation @s generic_x = @s xcoord_precise
$scoreboard players operation @s generic_x -= $(target) xcoord_precise
function math:absolute_value {score:"@s generic_x"}
execute store result storage ss_lib:distance input float 0.01 run scoreboard players get @s generic_x
data modify storage ss_lib:distance x set compute default float ss_lib:distance/scale

# calculating y delta
scoreboard players operation @s generic_y = @s ycoord_precise
$scoreboard players operation @s generic_y -= $(target) ycoord_precise
function math:absolute_value {score:"@s generic_y"}
execute store result storage ss_lib:distance input float 0.01 run scoreboard players get @s generic_y
data modify storage ss_lib:distance y set compute default float ss_lib:distance/scale

# calculating z delta
scoreboard players operation @s generic_z = @s zcoord_precise
$scoreboard players operation @s generic_z -= $(target) zcoord_precise
function math:absolute_value {score:"@s generic_z"}
execute store result storage ss_lib:distance input float 0.01 run scoreboard players get @s generic_z
data modify storage ss_lib:distance z set compute default float ss_lib:distance/scale

# calculating distance
return run compute default float ss_lib:distance/return