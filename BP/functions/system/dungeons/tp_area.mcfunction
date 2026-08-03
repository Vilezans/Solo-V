execute as @a[r=10] at @s in the_end run tp @s 10000 5 10000
execute in the_end run fill 10002 3 10002 9998 3 9998 obsidian
execute in the_end run fill 10002 4 10002 9998 6 9998 air
execute in the_end positioned 10000 5 10000 run kill @e[type=!player,r=100]
execute in the_end run structure load mystructure:limpeza ~-11~0~-5