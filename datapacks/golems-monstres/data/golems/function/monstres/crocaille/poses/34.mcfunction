# Crocaille, animation « gore », pose 2
scoreboard players set @s moteur.pose 35
scoreboard players add @s moteur.suite 1
execute on vehicle at @s run function moteur:deplacement/viser
