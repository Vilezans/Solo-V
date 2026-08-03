scoreboard players set @s uso 0
playsound random.orb @s ~~~ 1 0.7
scoreboard players remove @s rankroll 1
scoreboard players random @s chance 1 100
execute if entity @s[scores={chance=1..19}] run scoreboard players set @s rank 1
execute if entity @s[scores={chance=20..39}] run scoreboard players set @s rank 2
execute if entity @s[scores={chance=40..59}] run scoreboard players set @s rank 3
execute if entity @s[scores={chance=50..79}] run scoreboard players set @s rank 4
execute if entity @s[scores={chance=80..94}] run scoreboard players set @s rank 5
execute if entity @s[scores={chance=95..100}] run scoreboard players set @s rank 6
execute if entity @s[scores={chance=95..100}] run playsound beacon.power @s ~~~ 9999 1.15 9999
scoreboard players set @s chance 0