# Rouleroc, animation « pounce_land », pose 5
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.46118f,0.0169f],left_rotation:[-0.1906f,0f,0f,-0.9817f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.45448f,-0.0117f],left_rotation:[-0.1893f,0f,0f,-0.9819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.6921f,-0.50208f,0.1894f],left_rotation:[-0.2794f,0.0709f,-0.2355f,0.9281f],scale:[0.84f,0.84f,0.84f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.6921f,-0.50208f,0.1894f],left_rotation:[-0.2794f,-0.0709f,0.2355f,0.9281f],scale:[0.84f,0.84f,0.84f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2608f,-1.08398f,0.0788f],left_rotation:[0f,0f,0f,1f],scale:[0.84f,0.84f,0.84f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2608f,-1.08398f,0.0788f],left_rotation:[0f,0f,0f,1f],scale:[0.84f,0.84f,0.84f],right_rotation:[0f,0f,0f,1f]}}
