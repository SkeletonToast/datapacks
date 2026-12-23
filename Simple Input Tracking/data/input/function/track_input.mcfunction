scoreboard players set @a generic_i 0
$scoreboard players set @a[predicate=input:input/$(input)] generic_i 1

# score ticking
$scoreboard players add @a input.$(input).down 1
$scoreboard players add @a input.$(input).up 1

# if inputting
$scoreboard players set @a[scores={generic_i=1,input.$(input)=..-1}] input.$(input) 0
$scoreboard players add @a[scores={generic_i=1}] input.$(input) 1

# if not inputting
$scoreboard players set @a[scores={generic_i=0,input.$(input)=1..}] input.$(input) 0
$scoreboard players remove @a[scores={generic_i=0}] input.$(input) 1

# buffer / residual
$scoreboard players set @a[scores={input.$(input)=1}] input.$(input).down 0
$scoreboard players set @a[scores={input.$(input)=-1}] input.$(input).up 0