# Gravéternel, animation « walk », pose 3
scoreboard players set @s moteur.pose 160
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0497f,-2.41459f,2.3551f],left_rotation:[-0.3981f,0.0741f,-0.042f,0.9134f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.5057f,-3.93929f,0.1446f],left_rotation:[0.2555f,-0.0138f,-0.0236f,0.9664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.5005f,-4.20979f,-0.0026f],left_rotation:[0.0031f,0f,0.0005f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
