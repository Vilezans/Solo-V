scoreboard players set @s classroll 0
playsound random.pop @s ~~~ 9999 0.3 9999
playsound random.click @s ~~~ 9999 0.5 9999
execute if entity @s[scores={classe=1}] run tellraw @s {"rawtext":[{"text":"Classe Invocador"}]}
tag @s[scores={classe=1}] add Class:invocador
execute if entity @s[scores={classe=2}] run tellraw @s {"rawtext":[{"text":"Classe Paladino"}]}
tag @s[scores={classe=2}] add Class:paladino
execute if entity @s[scores={classe=3}] run tellraw @s {"rawtext":[{"text":"Classe Curandeiro"}]}
tag @s[scores={classe=3}] add Class:curandeiro
execute if entity @s[scores={classe=4}] run tellraw @s {"rawtext":[{"text":"Classe Assassino"}]}
give @s[scores={classe=4}] vz:e_dagger
tag @s[scores={classe=4}] add Class:assassino
execute if entity @s[scores={classe=5}] run tellraw @s{"rawtext":[{"text":"Classe Mago"}]}
tag @s[scores={classe=5}] add Class:mago
execute if entity @s[scores={classe=6}] run tellraw @s {"rawtext":[{"text":"Classe Guerreiro"}]}
tag @s[scores={classe=6}] add Class:guerreiro
execute if entity @s[scores={classe=7}] run tellraw @s {"rawtext":[{"text":"Classe Ranger"}]}
tag @s[scores={classe=7}] add Class:invocador
clear @s vz:classroll