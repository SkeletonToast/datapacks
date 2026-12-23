# assigning
$scoreboard players operation @s input.$(input).b1 = @s input.$(input).buffer
$scoreboard players operation @s input.$(input).b2 = @s input.$(input).buffer
$scoreboard players operation @s input.$(input).r1 = @s input.$(input).residual
$scoreboard players operation @s input.$(input).r1 = @s input.$(input).residual

# calculating
$scoreboard players operation @s input.$(input).b1 /= #const.20 value
$scoreboard players operation @s input.$(input).r1 /= #const.20 value

$scoreboard players operation @s input.$(input).b2 /= #const.2 value
$scoreboard players operation @s input.$(input).r2 /= #const.2 value
# $scoreboard players operation @s input.$(input).b2 *= #const.2 value
# $scoreboard players operation @s input.$(input).r2 *= #const.2 value

# modulating
$scoreboard players operation @s input.$(input).b2 %= #const.10 value
$scoreboard players operation @s input.$(input).r2 %= #const.10 value

# scoreboard players set input.$(input).b2 0
# scoreboard players set input.$(input).r2 0

# building title
$function input:display/recur {title:"$(title),{'text':'$(type) ','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b1'},'color':'$(color)'}, \
    {'text':'.','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b2'}'color':'$(color)'}, \
    {'text':'/','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r1'},'color':'$(color)'}, \
    {'text':'.','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r2'}'color':'$(color)'}, \
    {'text':' | ','color':'gray'}"}