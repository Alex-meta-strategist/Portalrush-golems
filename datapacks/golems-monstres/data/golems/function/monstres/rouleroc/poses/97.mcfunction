# Rouleroc, animation « tape », pose 3
scoreboard players set @s moteur.pose 98
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-0.43751f,-0.0918f],left_rotation:[-0.2034f,0f,0f,0.9791f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.45331f,-0.1131f],left_rotation:[-0.1969f,0f,0f,0.9804f],scale:[1.084f,1.084f,1.084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.6809f,-0.10801f,-0.07f],left_rotation:[-0.9825f,0.0642f,-0.011f,0.1746f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.6809f,-0.10801f,-0.07f],left_rotation:[-0.9825f,-0.0642f,0.011f,0.1746f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
