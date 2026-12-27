# Cognegrès, animation « punch », pose 10
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0908f,-1.02654f,0.4152f],left_rotation:[0.1891f,0.1506f,-0.0267f,0.97f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6882f,-1.12974f,0.712f],left_rotation:[-0.0769f,0.1769f,-0.0259f,0.9809f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.408f,-2.03024f,1.1694f],left_rotation:[-0.2979f,0.2097f,0.0475f,0.9301f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9367f,-1.96644f,-0.3386f],left_rotation:[0.1741f,0.1607f,0.1009f,0.9663f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2796f,-2.10554f,0.1049f],left_rotation:[-0.2802f,-0.0107f,-0.0024f,0.9599f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
