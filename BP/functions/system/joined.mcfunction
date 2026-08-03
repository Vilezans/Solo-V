execute as @s[name=Vilezan2007] run tellraw @a {"rawtext":[{"translate":"text.vilezan.joined"}]}
execute as @s[name=Vilezan2007] run playsound mob.wither.spawn @a
scoreboard players set @s cooldown 0
scoreboard players set @s joined 10
