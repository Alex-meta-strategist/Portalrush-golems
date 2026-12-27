# Gravéternel. Commence l'action « eveil ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 84..104
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 640
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function golems:monstres/graveternel/anim/eveil
