# consts
scoreboard players set #const.5 value 5
scoreboard players set #const.20 value 20
scoreboard players set #const.100 value 100

# assigning
$scoreboard players operation @s input.$(input).b1 = @s input.$(input).buffer
$scoreboard players operation @s input.$(input).r1 = @s input.$(input).residual
$scoreboard players operation @s input.$(input).b2 = @s input.$(input).buffer
$scoreboard players operation @s input.$(input).r1 = @s input.$(input).residual

# calculating
$scoreboard players operation @s input.$(input).b1 /= #const.20 value
$scoreboard players operation @s input.$(input).r1 /= #const.20 value

$scoreboard players operation @s input.$(input).b2 *= #const.5 value
$scoreboard players operation @s input.$(input).r2 *= #const.5 value

$scoreboard players operation @s input.$(input).b2 %= #const.100 value
$scoreboard players operation @s input.$(input).r2 %= #const.100 value

# scoreboard players set input.$(input).b2 0
# scoreboard players set input.$(input).r2 0

# building title
$execute if score @s input.$(input).b2 matches ..9 if score @s input.$(input).r2 matches ..9 run function input:display/recur {title:"$(title),{'text':'$(type) ','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b1'},'color':'$(color)'}, \
    {'text':'.0','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b2'}'color':'$(color)'}, \
    {'text':'/','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r1'},'color':'$(color)'}, \
    {'text':'.0','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r2'}'color':'$(color)'}, \
    {'text':' | ','color':'gray'}"}

$execute if score @s input.$(input).b2 matches ..9 unless score @s input.$(input).r2 matches ..9 run function input:display/recur {title:"$(title),{'text':'$(type) ','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b1'},'color':'$(color)'}, \
    {'text':'.0','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b2'},'color':'$(color)'}, \
    {'text':'/','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r1'},'color':'$(color)'}, \
    {'text':'.','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r2'},'color':'$(color)'}, \
    {'text':' | ','color':'gray'}"}

$execute unless score @s input.$(input).b2 matches ..9 unless score @s input.$(input).r2 matches ..9 run function input:display/recur {title:"$(title),{'text':'$(type) ','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b1'},'color':'$(color)'}, \
    {'text':'.','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b2'},'color':'$(color)'}, \
    {'text':'/','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r1'},'color':'$(color)'}, \
    {'text':'.','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r2'},'color':'$(color)'}, \
    {'text':' | ','color':'gray'}"}

$execute unless score @s input.$(input).b2 matches ..9 if score @s input.$(input).r2 matches ..9 run function input:display/recur {title:"$(title),{'text':'$(type) ','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b1'},'color':'$(color)'}, \
    {'text':'.','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).b2'},'color':'$(color)'}, \
    {'text':'/','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r1'},'color':'$(color)'}, \
    {'text':'.0','color':'$(color)'}, \
    {'score':{'name':'*','objective':'input.$(input).r2'},'color':'$(color)'}, \
    {'text':' | ','color':'gray'}"}