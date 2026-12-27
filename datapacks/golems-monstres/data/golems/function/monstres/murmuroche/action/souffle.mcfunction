# Murmuroche. Commence l'action « souffle ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 42..54
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function golems:monstres/murmuroche/anim/souffle
