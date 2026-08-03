execute as @a[hasitem={item=vz:punhos,location=slot.weapon.mainhand}] at @s run tag @s add punhos
execute as @a unless entity @s[hasitem={item=vz:punhos,location=slot.weapon.mainhand}] run tag @s remove punhos



#effects
execute as @a[hasitem={item=vz:kasaka_dagger,location=slot.weapon.mainhand}] run tag @s add kasaka_dagger
execute as @a[hasitem={item=vz:kasaka_dagger2,location=slot.weapon.offhand}] run tag @s add kasaka_dagger
execute as @a unless entity @s[hasitem={item=vz:kasaka_dagger,location=slot.weapon.mainhand}] unless entity @s[hasitem={item=vz:kasaka_dagger2,location=slot.weapon.offhand}] run tag @s remove kasaka_dagger

execute as @a[hasitem={item=vz:knight_killer,location=slot.weapon.mainhand}] run tag @s add knight_killer
execute as @a[hasitem={item=vz:knight_killer2,location=slot.weapon.offhand}] run tag @s add knight_killer
execute as @a unless entity @s[hasitem={item=vz:knight_killer,location=slot.weapon.mainhand}] unless entity @s[hasitem={item=vz:knight_killer2,location=slot.weapon.offhand}] run tag @s remove knight_killer




#gatilhos

execute as @a[tag=adaga1,tag=!adaga2] run scoreboard players set @s adaga 1
execute as @a[tag=!adaga1,tag=!adaga2] run scoreboard players set @s adaga 0
execute as @a[tag=adaga1,tag=adaga2] run scoreboard players set @s adaga 2



execute as @a[hasitem={item=vz:kasaka_dagger,location=slot.weapon.mainhand}] at @s run tag @s add adaga1

execute as @a[hasitem={item=vz:kasaka_dagger2,location=slot.weapon.offhand}] at @s run tag @s add adaga2

execute as @a[hasitem={item=vz:knight_killer,location=slot.weapon.mainhand}] at @s run tag @s add adaga1

execute as @a[hasitem={item=vz:knight_killer2,location=slot.weapon.offhand}] at @s run tag @s add adaga2

execute as @a[hasitem={item=vz:a_dagger,location=slot.weapon.mainhand}] at @s run tag @s add adaga1

execute as @a[hasitem={item=vz:a_dagger2,location=slot.weapon.offhand}] at @s run tag @s add adaga2

execute as @a[hasitem={item=vz:b_dagger,location=slot.weapon.mainhand}] at @s run tag @s add adaga1

execute as @a[hasitem={item=vz:b_dagger2,location=slot.weapon.offhand}] at @s run tag @s add adaga2

execute as @a[hasitem={item=vz:c_dagger,location=slot.weapon.mainhand}] at @s run tag @s add adaga1

execute as @a[hasitem={item=vz:c_dagger2,location=slot.weapon.offhand}] at @s run tag @s add adaga2

execute as @a[hasitem={item=vz:d_dagger,location=slot.weapon.mainhand}] at @s run tag @s add adaga1

execute as @a[hasitem={item=vz:d_dagger2,location=slot.weapon.offhand}] at @s run tag @s add adaga2

execute as @a[hasitem={item=vz:e_dagger,location=slot.weapon.mainhand}] at @s run tag @s add adaga1

execute as @a[hasitem={item=vz:e_dagger2,location=slot.weapon.offhand}] at @s run tag @s add adaga2

execute as @a unless entity @s[hasitem={item=vz:kasaka_dagger,location=slot.weapon.mainhand}] unless entity @s[hasitem={item=vz:knight_killer,location=slot.weapon.mainhand}] unless entity @a[hasitem={item=vz:a_dagger,location=slot.weapon.mainhand}] unless entity @a[hasitem={item=vz:b_dagger,location=slot.weapon.mainhand}] unless entity @a[hasitem={item=vz:c_dagger,location=slot.weapon.mainhand}] unless entity @a[hasitem={item=vz:d_dagger,location=slot.weapon.mainhand}] unless entity @a[hasitem={item=vz:e_dagger,location=slot.weapon.mainhand}] run tag @s remove adaga1
execute as @a unless entity @s[hasitem={item=vz:kasaka_dagger2,location=slot.weapon.offhand}] unless entity @s[hasitem={item=vz:knight_killer2,location=slot.weapon.offhand}] unless entity @a[hasitem={item=vz:a_dagger2,location=slot.weapon.offhand}] unless entity @a[hasitem={item=vz:b_dagger2,location=slot.weapon.offhand}] unless entity @a[hasitem={item=vz:c_dagger2,location=slot.weapon.offhand}] unless entity @a[hasitem={item=vz:d_dagger2,location=slot.weapon.offhand}] unless entity @a[hasitem={item=vz:e_dagger2,location=slot.weapon.offhand}] run tag @s remove adaga2
















execute as @a[scores={adaga=1..2},tag=Class:assassino] at @s run function ataques/dagger/set
execute as @a[tag=punhos] at @s run function ataques/punhos/set