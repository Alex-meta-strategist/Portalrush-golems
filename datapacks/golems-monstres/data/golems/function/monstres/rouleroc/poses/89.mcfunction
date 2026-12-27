# Rouleroc, animation « spawn », pose 9
scoreboard players set @s moteur.pose 90
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function golems:monstres/rouleroc/coup/spawn_13
