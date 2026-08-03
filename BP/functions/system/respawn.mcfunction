effect @s resistance 1 3 true
effect @s[scores={respawn=5..}] invisibility 1 1 true
playanimation @s animation.player.spawn
effect @s instant_health 1 255 true
particle vz:spawn ~~~
scoreboard players add @s mana 9999999