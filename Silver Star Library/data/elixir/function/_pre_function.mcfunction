execute unless score $elixir.total_statuses elixir.total_statuses matches 0.. store result score $elixir.total_statuses elixir.total_statuses run data get storage elixir total_statuses 1
execute if score $elixir.total_statuses value > $elixir.total_statuses elixir.total_statuses run scoreboard players operation $elixir.total_statuses value -= $elixir.total_statuses elixir.total_statuses

execute if score $elixir.gamerule.milk_clear_statuses true matches 1 run function elixir:clear_all_statuses
scoreboard players set @a[scores={elixir.drink_milk=1..}] elixir.drink_milk 0

# ssid tracking
function ssid:api/track_data {namespace:elixir,path:data}