# Quand le Gravéternel tombe, ses Roulerocs tombent en miettes avec lui (appelée par #moteur:mort).
execute unless entity @s[tag=golems.monstres.racine.graveternel] run return 0
execute as @e[type=minecraft:item_display,tag=golems.monstres.renfort,scores={moteur.mort=0},distance=..80] on vehicle run kill @s
