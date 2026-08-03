execute if entity @s[scores={forca=10..19},tag=sneak] run effect @s jump_boost 1 1 true
execute if entity @s[scores={forca=20..29},tag=sneak] run effect @s jump_boost 1 2 true
execute if entity @s[scores={forca=30..39},tag=sneak] run effect @s jump_boost 1 3 true
execute if entity @s[scores={forca=40..49},tag=sneak] run effect @s jump_boost 1 4 true
execute if entity @s[scores={forca=50..59},tag=sneak] run effect @s jump_boost 1 5 true
execute if entity @s[scores={forca=60..69},tag=sneak] run effect @s jump_boost 1 6 true
execute if entity @s[scores={forca=70..79},tag=sneak] run effect @s jump_boost 1 7 true
execute if entity @s[scores={forca=80..89},tag=sneak] run effect @s jump_boost 1 8 true
execute if entity @s[scores={forca=90..99},tag=sneak] run effect @s jump_boost 1 9 true
execute if entity @s[scores={forca=100..},tag=sneak] run effect @s jump_boost 1 10 true



execute if entity @s[scores={agilidade=10..19}] run effect @s speed 1 1 true
execute if entity @s[scores={agilidade=20..29}] run effect @s speed 1 2 true
execute if entity @s[scores={agilidade=30..39}] run effect @s speed 1 3 true
execute if entity @s[scores={agilidade=40..49}] run effect @s speed 1 4 true
execute if entity @s[scores={agilidade=50..59}] run effect @s speed 1 5 true
execute if entity @s[scores={agilidade=60..69}] run effect @s speed 1 6 true
execute if entity @s[scores={agilidade=70..79}] run effect @s speed 1 7 true
execute if entity @s[scores={agilidade=80..89}] run effect @s speed 1 8 true
execute if entity @s[scores={agilidade=90..99}] run effect @s speed 1 9 true
execute if entity @s[scores={agilidade=100..}] run effect @s speed 1 10 true

execute if entity @s[scores={agilidade=50..},tag=!watger_walking] run tag @s add water_walking
execute if entity @s[scores={agilidade=10..}] unless block ~ ~-1 ~ minecraft:air run particle vz:sprint ~~~