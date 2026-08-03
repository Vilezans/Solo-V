# Ainda não possui uma classe
titleraw @s[scores={classroll=1..,classe=0}] actionbar {"rawtext":[{"text":"§6► Você tem: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Giros! | Clique para roletar sua classe"}]}

# Possui giros e recebeu uma classe
titleraw @s[scores={classroll=1..,classe=6}] actionbar {"rawtext":[{"text":"§6► GUERREIRO      §7| Giros: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={classroll=1..,classe=5}] actionbar {"rawtext":[{"text":"§5► MAGO      §7| Giros: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={classroll=1..,classe=4}] actionbar {"rawtext":[{"text":"§e► ASSASSINO      §7| Giros: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={classroll=1..,classe=3}] actionbar {"rawtext":[{"text":"§a► CURANDEIRO      §7| Giros: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={classroll=1..,classe=2}] actionbar {"rawtext":[{"text":"§1► PALADINO      §7| Giros: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={classroll=1..,classe=1}] actionbar {"rawtext":[{"text":"§8► INVOCADOR      §7| Giros: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Soco para aceitar"}]}
titleraw @s[scores={classroll=1..,classe=7}] actionbar {"rawtext":[{"text":"§8► Ranger      §7| Giros: §r"},{"score":{"name":"*","objective":"classroll"}},{"text":" §7| Soco para aceitar"}]}

# Sem giros e ainda sem classe
titleraw @s[scores={classroll=0,classe=0}] actionbar {"rawtext":[{"text":"§4Você não tem mais giros | Soco para continuar"}]}

# Sem giros, mas mantendo a classe escolhida na tela
titleraw @s[scores={classroll=0,classe=6}] actionbar {"rawtext":[{"text":"§6► GUERREIRO      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={classroll=0,classe=5}] actionbar {"rawtext":[{"text":"§5► MAGO      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={classroll=0,classe=4}] actionbar {"rawtext":[{"text":"§e► ASSASSINO      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={classroll=0,classe=3}] actionbar {"rawtext":[{"text":"§a► CURANDEIRO      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={classroll=0,classe=2}] actionbar {"rawtext":[{"text":"§1► PALADINO      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={classroll=0,classe=1}] actionbar {"rawtext":[{"text":"§8► INVOCADOR      §7| §4Sem giros §7| Soco para continuar"}]}
titleraw @s[scores={classroll=0,classe=7}] actionbar {"rawtext":[{"text":"§8► Ranger      §7| §4Sem giros §7| Soco para continuar"}]}









execute as @s[scores={classroll=1..,uso=1..}] run function system/menu/rollclasse
execute as @s[scores={soco=1..,classe=!0}] run function system/menu/set2


