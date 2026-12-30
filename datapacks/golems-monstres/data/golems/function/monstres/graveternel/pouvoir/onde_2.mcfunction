# Gravéternel. L'onde de choc passe à 4.0 blocs : on l'évite en sautant.
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=2.6..5.4] if predicate moteur:au_sol run function moteur:frapper {degats:1.4,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:block.deepslate.break hostile @a[distance=..48] ~ ~ ~ 1.4 0.74
execute rotated ~0 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~18 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~36 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~54 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~72 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~90 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~108 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~126 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~144 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~162 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~180 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~198 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~216 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~234 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~252 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~270 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~288 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~306 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~324 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
execute rotated ~342 0 run particle minecraft:block{block_state:"minecraft:stone"} ^ ^.15 ^4.0 .25 .1 .25 0.1 6 normal @a[distance=..64]
