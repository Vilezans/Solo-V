scoreboard objectives add mana dummy mana
scoreboard objectives add cooldown dummy recarga
scoreboard objectives add manamax dummy max
scoreboard objectives add uso dummy
scoreboard objectives add soco dummy
scoreboard objectives add iframe dummy
scoreboard objectives add chance dummy
scoreboard objectives add forca dummy
scoreboard objectives add agilidade dummy
scoreboard objectives add adaga dummy
scoreboard objectives add adagamaestry dummy
scoreboard objectives add espada dummy
scoreboard objectives add espadamaestry dummy
scoreboard objectives add move1 dummy
scoreboard objectives add move1s dummy
scoreboard objectives add rank dummy
scoreboard objectives add classe dummy
scoreboard objectives add classevariation dummy
scoreboard objectives add rankroll dummy
scoreboard objectives add classroll dummy
scoreboard objectives add vitalidade dummy
scoreboard objectives add chancesoco dummy
scoreboard objectives add mobevent dummy
scoreboard objectives add vida dummy
scoreboard objectives add respawn dummy
scoreboard objectives add idle dummy
scoreboard objectives add idle2 dummy
scoreboard objectives add dagger_dash dummy
scoreboard objectives add joined dummy
scoreboard objectives add armadura dummy
scoreboard objectives add menucut dummy
scoreboard objectives add menu_music dummy

gamerule falldamage false
gamerule doimmediaterespawn true
gamerule keepinventory true
gamerule naturalregeneration false  
gamerule showtags false
gamerule mobgriefing false


tag @a[tag=!cmc] add menu
scoreboard players set @a[tag=!cmc] mana 10
scoreboard players set @a[tag=!cmc] manamax 10
scoreboard players set @a[tag=!cmc] cooldown 0
scoreboard players set @e[tag=!cmc] iframe 0
scoreboard players set @a[tag=!cmc] forca 0
scoreboard players set @e[tag=!cmc] chance 0
scoreboard players set @e[tag=!cmc] agilidade 0
scoreboard players set @e[tag=!cmc] adaga 0
scoreboard players set @e[tag=!cmc] adagamaestry 0
scoreboard players set @e[tag=!cmc] espada 0
scoreboard players set @e[tag=!cmc] espadamaestry 0
scoreboard players set @e[tag=!cmc] move1 0
scoreboard players set @e[tag=!cmc] move1s 0
scoreboard players set @e[tag=!cmc] rank 0
scoreboard players set @e[tag=!cmc] classe 0
scoreboard players set @e[tag=!cmc] vitalidade 0
scoreboard players set @e[tag=!cmc] chancesoco 0
scoreboard players set @e[tag=!cmc] classevariation 0
scoreboard players set @e[tag=!cmc] mobevent 0
scoreboard players set @e[tag=!cmc] respawn 0
scoreboard players set @e[tag=!cmc] vida 20
scoreboard players set @e[tag=!cmc] idle 0
scoreboard players set @e[tag=!cmc] idle2 0
scoreboard players set @e[tag=!cmc] dagger_dash 0
scoreboard players set @e[tag=!cmc] menucut 0
scoreboard players set @e[tag=!cmc] menu_music 0
scoreboard players set @e[tag=!cmc,name=Vilezan2007] rankroll 1000
scoreboard players set @e[tag=!cmc,name=Vilezan2007] classroll 1000
scoreboard players set @e[tag=!cmc,name=!Vilezan2007] rankroll 3
scoreboard players set @e[tag=!cmc,name=!Vilezan2007] classroll 3
give @a[tag=!cmc] vz:punhos 1 0 {"item_lock": {"mode": "lock_in_inventory"}}
give @a[tag=!cmc] vz:rankroll 1 0 {"item_lock": {"mode": "lock_in_inventory"}}
give @a[tag=!cmc] vz:classroll 1 0 {"item_lock": {"mode": "lock_in_inventory"}}
tag @a[tag=!cmc] add cmc
execute as @a[tag=menu] at @s run function system/menu/_menu

execute as @a[scores={vitalidade=1..}] at @s run function system/vida 
execute positioned as @e[family=corpo] run particle vz:idle ~~1~

execute as @a[scores={uso=1..},hasitem={item=spyglass,location=slot.weapon.mainhand}] at @s run effect @s invisibility 1 1 false

execute as @e[family=boss,scores={vida=..3}] at @s run event entity @s death
execute as @e[family=boss,scores={vida=1..,cooldown=1}] at @s run effect @s regeneration 10 2 true
execute as @e[family=boss,scores={vida=1..,cooldown=0}] at @s run scoreboard players set @s cooldown 60
execute as @e[type=vz:kasaka_boss] at @s run scoreboard players set @s armadura 4



execute as @e[scores={armadura=1}] at @s run effect @s resistance infinite 0 true 
execute as @e[scores={armadura=2}] at @s run effect @s resistance infinite 1 true 
execute as @e[scores={armadura=3}] at @s run effect @s resistance infinite 2 true 
execute as @e[scores={armadura=4}] at @s run effect @s resistance infinite 3 true 

hud @a hide hunger
hud @a[tag=!menu] hide item_text
hud @a hide status_effects
hud @a hide armor
hud @a hide horse_health
hud @a hide health

execute as @e[type=xp_orb] at @s unless entity @a[tag=monarca_sombras,r=20] run kill @s
execute as @a[scores={vida=..0}] at @s run scoreboard players set @s respawn 10
execute as @a[scores={respawn=1..}] at @s run function system/respawn
execute as @a if score @s mana > @s manamax run scoreboard players operation @s mana = @s manamax

execute as @a[scores={idle2=6000}] at @s run playanimation @s animation.player.inidle
execute as @a[scores={idle2=6000..},tag=!menu] at @s run scoreboard players set @s cooldown 5
execute as @a[scores={idle2=6009..}] at @s run playanimation @s animation.player.idle
execute as @a[scores={idle2=6012..}] at @s run particle vz:idle ~~~
execute as @a[scores={idle2=6012..}] at @s run effect @s slowness 1 3 true
execute as @a[scores={idle2=6012..}] at @s run effect @s regeneration 1 10 true
execute as @a[scores={idle2=6012..}] at @s run effect @s resistance 1 4 true



execute as @a[scores={dungeon=2}] at @s run function system/dungeon/set



execute as @a[tag=sprint] at @s run function system/sprint
execute as @a[tag=!adm] at @s run function system/world

effect @a saturation infinite 255 true
execute as @a[tag=iframe] run effect @s resistance 1 5 true

effect @a[scores={agilidade=10..49}] haste infinite 1 true
effect @a[scores={agilidade=50..}] haste infinite 2 true

execute as @a[tag=in_spawn] run inputpermission set @s movement disabled
execute as @a[tag=menu] run inputpermission set @s movement disabled
execute as @a[tag=!in_spawn,tag=!menu] run inputpermission set @s movement enabled


execute positioned as @e[family=dungeon] run particle vz:xp6 ~~~
scoreboard players remove @a[scores={joined=1..}] joined 1
scoreboard players set @a[scores={joined=..-1}] joined 0
tellraw @a[scores={joined=1}] {"rawtext":[{"translate":"text.init.world"}]}