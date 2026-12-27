# Cognegrès, animation « punch », pose 14
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.7292f,0.4695f],left_rotation:[0.0262f,0f,0f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.9137f,-1.8853f,0.3568f],left_rotation:[-0.2156f,0.0319f,-0.0811f,0.9726f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.1848f,-1.6696f,0.2111f],left_rotation:[-0.147f,-0.0314f,0.0997f,0.9836f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2812f,-2.1103f,0.0528f],left_rotation:[-0.1715f,0f,0f,0.9852f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2812f,-2.425f,0.0401f],left_rotation:[0.2544f,0f,0f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
