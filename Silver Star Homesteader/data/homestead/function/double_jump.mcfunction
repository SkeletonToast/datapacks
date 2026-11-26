# do movement
scoreboard players set $x player_motion.api.launch 0
scoreboard players set $y player_motion.api.launch 4000
scoreboard players set $z player_motion.api.launch 0
 attribute @s[scores={homestead.double_jump=3}] air_drag_modifier modifier remove double_jump.air_drag_modifier
execute as @s[scores={homestead.double_jump=3}] at @s run function player_motion:api/launch_xyz

# attributes
attribute @s[scores={homestead.double_jump=1}] air_drag_modifier modifier add double_jump.air_drag_modifier 4096 add_value
attribute @s air_drag_modifier modifier add double_jump.air_drag_modifier -1 add_multiplied_total
    # this only adds itself if the previous one wasn't added, as in, it got removed

# add score
scoreboard players add @s homestead.double_jump 1