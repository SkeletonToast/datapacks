execute unless score @s ssl.permissions_level matches 5.. if score @s ssid matches 0..999 run scoreboard players set @s ssid -1
$execute if data storage ssid:$(value) data run scoreboard players set @s ssid -1
$execute if score $ssid_verify_$(value) ssid matches $(value) run scoreboard players set @s ssid -1
execute if score @s ssid matches -1 run return fail

$execute unless score @s ssid matches -1 run function ssid:internal/initialize_storage {value:$(value)}
$scoreboard players set $ssid_verify_$(value) ssid $(value)