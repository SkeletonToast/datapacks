scoreboard players add @s elixir.storage.increment 1
scoreboard players add @s elixir.storage.increment_2 1

$function parse:macros/simple {score:"@s elixir.storage.increment",function:"elixir:storage/remove/parse",macros:"source:$(source),status:$(status),ssid:$(ssid)"}