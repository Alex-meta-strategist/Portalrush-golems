# Rouleroc, animation « tape », pose 7
scoreboard players set @s moteur.pose 102
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.65287f,0.2317f],left_rotation:[0.2011f,0f,0f,0.9796f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-0.57987f,0.0487f],left_rotation:[0.046f,0f,0f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.709f,-0.69477f,0.4173f],left_rotation:[-0.3097f,-0.0039f,0.0116f,0.9507f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.709f,-0.69477f,0.4173f],left_rotation:[-0.3097f,0.0039f,-0.0116f,0.9507f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function golems:monstres/rouleroc/coup/tape_12
