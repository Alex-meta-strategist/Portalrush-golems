# Cognegrès. Commence l'action « slam ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 62..78
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function golems:monstres/cognegres/anim/slam
