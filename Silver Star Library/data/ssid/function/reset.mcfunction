$execute if score $ssid_verify_$(value) ssid matches 528 run return fail
$execute if score $ssid_verify_$(value) ssid matches 183 run return fail

$data remove storage ssid:$(value) data

$scoreboard players set @e[scores={ssid=$(value)}] ssid -1
$scoreboard players reset $ssid_verify_$(value) ssid