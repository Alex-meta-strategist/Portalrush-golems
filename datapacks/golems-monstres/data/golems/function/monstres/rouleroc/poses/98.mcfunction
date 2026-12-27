# Rouleroc, animation « tape », pose 4
scoreboard players set @s moteur.pose 99
scoreboard players add @s moteur.suite 3
execute on vehicle at @s run function moteur:deplacement/viser
