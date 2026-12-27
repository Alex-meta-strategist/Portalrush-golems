# Crocaille, animation « pounce_land », pose 3
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
