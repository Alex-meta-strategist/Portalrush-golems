# Crocaille, animation « pounce_prepare », pose 4
scoreboard players set @s moteur.pose 81
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
