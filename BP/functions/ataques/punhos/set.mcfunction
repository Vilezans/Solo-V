effect @s weakness 1 99 true
execute if entity @s[scores={soco=1..,chancesoco=..0,cooldown=0,iframe=..0},tag=!iframe] run scoreboard players random @s chancesoco 1 4
execute if entity @s[scores={uso=1..,chancesoco=..0,cooldown=0,iframe=..0},tag=!iframe] run function ataques/punhos/parry


execute if entity @s[scores={chancesoco=1}] run tag @s add soco1
execute if entity @s[scores={chancesoco=2}] run tag @s add soco2
execute if entity @s[scores={chancesoco=3}] run tag @s add soco3
execute if entity @s[scores={chancesoco=4}] run tag @s add soco4


execute if entity @s[scores={chancesoco=1}] run function ataques/punhos/soco1
execute if entity @s[scores={chancesoco=2}] run function ataques/punhos/soco2
execute if entity @s[scores={chancesoco=3}] run function ataques/punhos/soco3
execute if entity @s[scores={chancesoco=4}] run function ataques/punhos/soco4
scoreboard players set @s[scores={chancesoco=1..}] chancesoco 0

