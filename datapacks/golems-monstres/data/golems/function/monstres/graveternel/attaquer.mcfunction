# Gravéternel. Choisit une attaque selon la distance (#p1 proche, #p2 moyenne, #p3 loin) et le hasard (#h).
scoreboard players set #p1 moteur.var 0
scoreboard players set #p2 moteur.var 0
scoreboard players set #p3 moteur.var 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..20] run scoreboard players set #p3 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..20] run scoreboard players set #p3 moteur.var 1
execute if score #p3 moteur.var matches 0 run return 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..8.5] run scoreboard players set #p2 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..8.5] run scoreboard players set #p2 moteur.var 1
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..4.8] run scoreboard players set #p1 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..4.8] run scoreboard players set #p1 moteur.var 1
execute store result score #h moteur.var run random value 1..100
execute if score @s moteur.recharge2 <= #t moteur.var if score @s moteur.vie matches ..38000 run return run function golems:monstres/graveternel/action/eveil
execute if score #p1 moteur.var matches 1 if score #h moteur.var matches ..34 run return run function golems:monstres/graveternel/action/cleave
execute if score #p1 moteur.var matches 1 if score #h moteur.var matches ..64 run return run function golems:monstres/graveternel/action/sweep
execute if score #p2 moteur.var matches 1 if score #h moteur.var matches ..92 run return run function golems:monstres/graveternel/action/seisme
execute if score #p1 moteur.var matches 1 run return run function golems:monstres/graveternel/action/cleave
execute if score #p2 moteur.var matches 1 run return run function golems:monstres/graveternel/action/piliers
execute if score #p3 moteur.var matches 1 if score #h moteur.var matches ..16 run return run function golems:monstres/graveternel/action/piliers
