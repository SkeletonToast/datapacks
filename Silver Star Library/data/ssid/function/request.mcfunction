execute if score @s ssid matches 1.. run scoreboard players operation @s generic_s = @s ssid
$scoreboard players set @s ssid $(value)
$function ssid:internal/verify {value:$(value)}
$execute unless score @s ssid matches -1 run tellraw @s "[Success] Your SSID has successfully set to $(value).\nSSID $(value) can no longer be used on this world."
$execute unless score @s ssid matches -1 run function ssid:api/copy_data {origin_score:generic_s,function:"ssid:copy_data",macros:"target:$(ssid),namespace:ssid,path:data"}
execute if score @s ssid matches -1 run tellraw @s "[Error] This SSID is already in use, or has been reserved. Please choose another."
execute if score @s ssid matches -1 run scoreboard players operation @s ssid = @s generic_s