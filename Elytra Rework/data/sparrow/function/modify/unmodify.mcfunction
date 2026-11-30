$item modify entity @s $(slot) sparrow:enable_glider
# $item modify entity @s $(slot) sparrow:remove_custom_data
$execute if score $sparrow.elytra.installed value matches -1 run item modify entity @s $(slot) sparrow:disenchant