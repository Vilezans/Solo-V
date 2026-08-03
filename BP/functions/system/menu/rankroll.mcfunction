# Ainda não recebeu um Rank
titleraw @s[scores={rankroll=1..,rank=0}] actionbar {"rawtext":[{"text":"§6► Você tem: §r"},{"score":{"name":"*","objective":"rankroll"}},{"text":" §7| Giros! | Clique para roletar seu Rank"}]}

# Possui giros e recebeu um Rank
titleraw @s[scores={rankroll=1..,rank=6}] actionbar {"rawtext":[{"text":"§6► RANK S      §7| Giros: §r"},{"score":{"name":"*","objective":"rankroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={rankroll=1..,rank=5}] actionbar {"rawtext":[{"text":"§5► RANK A      §7| Giros: §r"},{"score":{"name":"*","objective":"rankroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={rankroll=1..,rank=4}] actionbar {"rawtext":[{"text":"§e► RANK B      §7| Giros: §r"},{"score":{"name":"*","objective":"rankroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={rankroll=1..,rank=3}] actionbar {"rawtext":[{"text":"§a► RANK C      §7| Giros: §r"},{"score":{"name":"*","objective":"rankroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={rankroll=1..,rank=2}] actionbar {"rawtext":[{"text":"§1► RANK D      §7| Giros: §r"},{"score":{"name":"*","objective":"rankroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={rankroll=1..,rank=1}] actionbar {"rawtext":[{"text":"§8► RANK E      §7| Giros: §r"},{"score":{"name":"*","objective":"rankroll"}},{"text":" §7| Soco para aceitar"}]}

# Sem giros e ainda sem Rank
titleraw @s[scores={rankroll=0,rank=0}] actionbar {"rawtext":[{"text":"§4Você não tem mais giros §7| Soco para continuar"}]}

# Sem giros, mantendo o Rank escolhido
titleraw @s[scores={rankroll=0,rank=6}] actionbar {"rawtext":[{"text":"§6► RANK S      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={rankroll=0,rank=5}] actionbar {"rawtext":[{"text":"§5► RANK A      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={rankroll=0,rank=4}] actionbar {"rawtext":[{"text":"§e► RANK B      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={rankroll=0,rank=3}] actionbar {"rawtext":[{"text":"§a► RANK C      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={rankroll=0,rank=2}] actionbar {"rawtext":[{"text":"§1► RANK D      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={rankroll=0,rank=1}] actionbar {"rawtext":[{"text":"§8► RANK E      §7| §4Sem giros §7| Soco para continuar"}]}









execute as @s[scores={rankroll=1..,uso=1..}] run function system/menu/rollrank
execute as @s[scores={soco=1..,rank=!0}] run function system/menu/set1






