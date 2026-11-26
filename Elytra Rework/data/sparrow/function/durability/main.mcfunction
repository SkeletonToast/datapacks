execute unless items entity @s armor.chest elytra run return fail
$execute if items entity @s armor.chest elytra[enchantments~[{enchantments:"minecraft:unbreaking"}]] run function sparrow:durability/unbreaking {value:$(value)}
$execute unless items entity @s armor.chest elytra[enchantments~[{enchantments:"minecraft:unbreaking"}]] run function sparrow:durability/reduce {value:$(value)}