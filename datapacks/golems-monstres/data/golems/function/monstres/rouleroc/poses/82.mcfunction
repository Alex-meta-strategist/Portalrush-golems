# Rouleroc, animation « spawn », pose 2
scoreboard players set @s moteur.pose 83
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function golems:monstres/rouleroc/coup/spawn_1
