scoreboard players set @s uso 0
playsound random.orb @s ~~~ 1 0.7
scoreboard players remove @s classroll 1
scoreboard players random @s chance 1 100
execute if entity @s[scores={chance=1..15}] run scoreboard players set @s classe 6
execute if entity @s[scores={chance=16..19}] run scoreboard players set @s classe 7
execute if entity @s[scores={chance=20..39}] run scoreboard players set @s classe 5
execute if entity @s[scores={chance=40..59}] run scoreboard players set @s classe 4
execute if entity @s[scores={chance=50..79}] run scoreboard players set @s classe 3
execute if entity @s[scores={chance=80..94}] run scoreboard players set @s classe 2
execute if entity @s[scores={chance=95..100}] run scoreboard players set @s classe 1
execute if entity @s[scores={chance=95..100}] run playsound beacon.power @s ~~~ 1 1.15 1
scoreboard players set @s chance 0