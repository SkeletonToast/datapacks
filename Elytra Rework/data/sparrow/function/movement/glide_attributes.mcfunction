attribute @s air_drag_modifier modifier remove sparrow.glide.air_drag_modifier
attribute @s gravity modifier remove sparrow.glide.gravity
$attribute @s air_drag_modifier modifier add sparrow.glide.air_drag_modifier $(glide_air_drag_modifier) add_multiplied_total
$attribute @s gravity modifier add sparrow.glide.gravity $(glide_gravity) add_multiplied_total
attribute @s fall_damage_multiplier modifier add sparrow.glide.fall_damage_multiplier -1 add_multiplied_total
attribute @s step_height modifier add sparrow.glide.step_height 20 add_multiplied_total