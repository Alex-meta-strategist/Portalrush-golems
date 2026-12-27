# Rouleroc. Commence l'action « coup_de_boule ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 32..42
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function golems:monstres/rouleroc/anim/coup_de_boule
