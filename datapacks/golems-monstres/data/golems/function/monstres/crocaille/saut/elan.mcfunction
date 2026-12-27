# Crocaille. Quitte le sol.
scoreboard players set @s moteur.saut 0
tag @s remove golems.monstres.touche
execute on vehicle at @s run function moteur:deplacement/bondir
function golems:monstres/crocaille/anim/pounce_air
