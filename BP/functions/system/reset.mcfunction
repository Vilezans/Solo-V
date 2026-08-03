tag @s remove Class:guerreiro
tag @s remove Class:mago
tag @s remove Class:assassino
tag @s remove Class:curandeiro
tag @s remove Class:paladino
tag @s remove Class:minecraftiano
clear @s
tag @s remove cmc
scoreboard players set @s vitalidade 0
scoreboard players set @s forca 0
scoreboard players set @s agilidade 0
scoreboard players set @s manamax 10
tellraw @s {"rawtext":[{"translate":"text.reset"}]}