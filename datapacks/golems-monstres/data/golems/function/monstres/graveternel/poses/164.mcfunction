# Gravéternel, animation « walk », pose 8
scoreboard players set @s moteur.pose 165
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.3169f,-1.67284f,0.2103f],left_rotation:[0.1381f,-0.0323f,-0.0644f,0.9878f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.2682f,-1.67194f,0.4501f],left_rotation:[-0.0696f,-0.0666f,0.0805f,0.9921f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.4992f,-3.53254f,0.0397f],left_rotation:[-0.1074f,0.0235f,0.0286f,0.9935f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
