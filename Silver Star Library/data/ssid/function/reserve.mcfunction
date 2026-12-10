$execute if data storage ssid:$(value) data run return fail
$scoreboard players set $(player) ssid $(value)
$function ssid:internal/initialize_storage {value:$(value)}
$scoreboard players set $ssid_verify_$(value) ssid $(value)