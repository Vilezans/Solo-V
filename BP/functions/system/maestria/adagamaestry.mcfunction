scoreboard players random @s[tag=!crit] chance 1 100
scoreboard players set @s[tag=crit] chance 2
execute if entity @s[scores={chance=1..2}] run scoreboard players add @s adagamaestry 1
execute as @s[scores={forca=50..,chance=1..2}] positioned ^^^1.85 if entity  @e[r=1.8,tag=!iframe,scores={iframe=..0},type=!item,family=!projectile,type=!xp_orb,type=!arrow,type=!thrown_trident,type=!fireball,type=!dragon_fireball,type=!small_fireball,type=!fireworks_rocket,type=!fishing_hook,type=!splash_potion,type=!area_effect_cloud,type=!snowball,type=!egg,type=!falling_block,type=!armor_stand] positioned as @a[r=10] run particle vz:impactframe ^^0.3^
execute as @s[scores={forca=50..,chance=1..2}] positioned ^^^1.85 if entity  @e[r=1.8,tag=!iframe,scores={iframe=..0},type=!item,family=!projectile,type=!xp_orb,type=!arrow,type=!thrown_trident,type=!fireball,type=!dragon_fireball,type=!small_fireball,type=!fireworks_rocket,type=!fishing_hook,type=!splash_potion,type=!area_effect_cloud,type=!snowball,type=!egg,type=!falling_block,type=!armor_stand] positioned as @a[r=10] run particle vz:impactframe ^^0.5^
execute as @s[scores={forca=50..,chance=1..2}] positioned ^^^1.85 if entity  @e[r=1.8,tag=!iframe,scores={iframe=..0},type=!item,family=!projectile,type=!xp_orb,type=!arrow,type=!thrown_trident,type=!fireball,type=!dragon_fireball,type=!small_fireball,type=!fireworks_rocket,type=!fishing_hook,type=!splash_potion,type=!area_effect_cloud,type=!snowball,type=!egg,type=!falling_block,type=!armor_stand] positioned as @a[r=10] run particle vz:impactframe ^^1^
execute as @s[scores={forca=50..,chance=1..2}] positioned ^^^1.85 if entity  @e[r=1.8,tag=!iframe,scores={iframe=..0},type=!item,family=!projectile,type=!xp_orb,type=!arrow,type=!thrown_trident,type=!fireball,type=!dragon_fireball,type=!small_fireball,type=!fireworks_rocket,type=!fishing_hook,type=!splash_potion,type=!area_effect_cloud,type=!snowball,type=!egg,type=!falling_block,type=!armor_stand] positioned as @a[r=10] run particle vz:impactframe ^^^
execute if entity @s[scores={forca=50..,chance=1..2}] at @s positioned ^^^1.85  run camerashake add @a[r=12] 1 0.3 positional
execute if entity @s[scores={chance=1..2}] at @s run particle vz:up ~~~
execute if entity @s[scores={chance=1..2}] at @s run playsound random.levelup @s ~~~ 999999 0.5 999999
execute if entity @s[scores={chance=1..2}] at @s run playsound random.levelup @s ~~~ 999999 1 999999
execute if entity @s[scores={chance=1..2}] at @s run summon xp_orb ^^0.8^0.3
execute as @s[scores={chance=1..2}] run tellraw @a {"rawtext":[{"text":"§s+1 de Maestria com Adagas"}]}
execute as @s[scores={adagamaestry=50}] run tellraw @a {"rawtext":[{"text":"§aNovo estilo de combate com adagas desbloqueado"}]}
scoreboard players set @s chance 0