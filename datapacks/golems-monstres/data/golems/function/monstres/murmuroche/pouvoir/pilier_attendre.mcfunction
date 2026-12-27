# À chaque tick, exécutée par la marque : un cercle au sol, puis le pilier.
execute if score @s golems.monstres.fin <= #t moteur.var run return run function golems:monstres/murmuroche/pouvoir/pilier_jaillir
execute if score #q moteur.var matches 1 run return 0
execute rotated ~0 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
execute rotated ~45 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
execute rotated ~90 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
execute rotated ~135 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
execute rotated ~180 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
execute rotated ~225 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
execute rotated ~270 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
execute rotated ~315 0 run particle minecraft:end_rod ^ ^.08 ^1.5 0 0 0 0 1 force @a[distance=..64]
particle minecraft:block{block_state:"minecraft:cobblestone"} ~ ~.05 ~ .7 0 .7 0.02 5 normal @a[distance=..64]
