# Rouleroc, animation « pounce_land », pose 8
scoreboard players set @s moteur.pose 65
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7367f,-0.78805f,0.0311f],left_rotation:[0.1396f,-0.0232f,-0.0285f,0.9895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7367f,-0.78805f,0.0311f],left_rotation:[0.1396f,0.0232f,0.0285f,0.9895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
