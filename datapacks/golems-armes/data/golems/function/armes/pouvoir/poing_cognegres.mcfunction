# Poing de Cognegrès : sonne la cible.
effect give @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] minecraft:slowness 2 3 true
effect give @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] minecraft:weakness 2 0 true
execute at @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run particle minecraft:block{block_state:"minecraft:cobblestone"} ~ ~1 ~ .4 .5 .4 0.15 30 normal @a[distance=..64]
execute at @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run playsound minecraft:entity.iron_golem.attack hostile @a[distance=..48] ~ ~ ~ 1 0.7
