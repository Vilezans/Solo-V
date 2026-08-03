scoreboard players random @s chance 1 2
execute if entity @s[scores={chance=1}] run summon warden
execute if entity @s[scores={chance=2}] run summon ravager
effect @e[type=ravager] resistance infinite 4 true