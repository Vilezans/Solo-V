scoreboard players remove @s[scores={dagger_dash=1..}] dagger_dash 1
scoreboard players set @s[scores={dagger_dash=..-1}] dagger_dash 0

effect @s weakness 1 99 true

execute if entity @s[scores={cooldown=0,uso=1..,adaga=1},tag=!sneak] run function ataques/dagger/solo/parry


execute if entity @s[scores={cooldown=0,uso=1..,adaga=2,agilidade=..49},tag=sneak] run titleraw @s actionbar {"rawtext":[{"text":"§4Você não tem §1Agilidade§4 o suficiente"},{"text":"\n§4► Você tem: §1"},{"score":{"name":"*","objective":"agilidade"}},{"text":"\n§4► Você precisa: §150+§4 §r"}]}
execute if entity @s[scores={cooldown=0,uso=1..,adaga=2,agilidade=50..},tag=sneak] run scoreboard players set @s dagger_dash 23
execute if entity @s[scores={cooldown=0,uso=1..,agilidade=50..,adaga=2},tag=sneak,name=!aVilezan2007] run scoreboard players set @s cooldown 120

execute if entity @s[scores={dagger_dash=1..}] run function ataques/dagger/dup/dash 
scoreboard players set @s[scores={adaga=1,soco=1..,cooldown=0,move1=0}] move1 1
tag @s[scores={dagger_dash=1..}] add dagger_dash
tag @s[scores={dagger_dash=0}] remove dagger_dash
scoreboard players set @s[scores={adaga=2,adagamaestry=..49,soco=1..,cooldown=0,move1=0}] move1 6
scoreboard players set @s[scores={adaga=2,adagamaestry=50..,soco=1..,cooldown=0,move1=0}] move1 11
execute if entity @s[scores={move1=1,cooldown=0,soco=1..}] run function ataques/dagger/solo/basic/1
execute if entity @s[scores={move1=2,cooldown=0,soco=1..}] run function ataques/dagger/solo/basic/2
execute if entity @s[scores={move1=3,cooldown=0,soco=1..}] run function ataques/dagger/solo/basic/3
execute if entity @s[scores={move1=4,cooldown=0,soco=1..}] run function ataques/dagger/solo/basic/4
execute if entity @s[scores={move1=5,cooldown=0,soco=1..}] run function ataques/dagger/solo/basic/5

execute if entity @s[scores={move1=6,cooldown=0,soco=1..}] run function ataques/dagger/dup/basic/1
execute if entity @s[scores={move1=7,cooldown=0,soco=1..}] run function ataques/dagger/dup/basic/2
execute if entity @s[scores={move1=8,cooldown=0,soco=1..}] run function ataques/dagger/dup/basic/3
execute if entity @s[scores={move1=9,cooldown=0,soco=1..}] run function ataques/dagger/dup/basic/4
execute if entity @s[scores={move1=10,cooldown=0,soco=1..}] run function ataques/dagger/dup/basic/5

execute if entity @s[scores={move1=11,cooldown=0,soco=1..}] run function ataques/dagger/dup/advanced/1
execute if entity @s[scores={move1=12,cooldown=0,soco=1..}] run function ataques/dagger/dup/advanced/2
execute if entity @s[scores={move1=13,cooldown=0,soco=1..}] run function ataques/dagger/dup/advanced/3
execute if entity @s[scores={move1=14,cooldown=0,soco=1..}] run function ataques/dagger/dup/advanced/4
execute if entity @s[scores={move1=15,cooldown=0,soco=1..}] run function ataques/dagger/dup/advanced/5



scoreboard players remove @s[scores={move1s=1..}] move1s 1
scoreboard players set @s[scores={move1s=..-1}] move1s 0

#playsound mob.enderdragon.flap @a[r=33] ~~~ 99999 1.25 99999























