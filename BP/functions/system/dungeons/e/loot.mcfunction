scoreboard players random @s chance 1 4
execute if entity @s[scores={chance=1}] run setblock ~~~ diamond_block
execute if entity @s[scores={chance=2}] run setblock ~~~ gold_block
execute if entity @s[scores={chance=3}] run setblock ~~~ emerald_block
execute if entity @s[scores={chance=4}] run setblock ~~~ vz:mana_block