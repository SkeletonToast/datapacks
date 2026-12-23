execute if score @s ssid matches 1.. run scoreboard players operation @s generic_s = @s ssid
$scoreboard players set @s ssid $(value)
$function ssid:internal/verify {value:$(value)}
$execute unless score @s ssid matches -1 run tellraw @s "[Success] Your SSID has successfully set to $(value).\nSSID $(value) can no longer be used on this world."
execute if score @s ssid matches -1 run tellraw @s "[Error] This SSID is already in use, or has been reserved. Please choose another."
execute if score @s ssid matches -1 run scoreboard players operation @s ssid = @s generic_s