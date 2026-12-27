# Cognegrès, animation « walk », pose 12
scoreboard players set @s moteur.pose 106
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.1714f,-1.69803f,0.3879f],left_rotation:[-0.2044f,0.0503f,-0.0757f,0.9747f],scale:[0.96f,0.96f,0.96f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2894f,-2.41653f,0.0493f],left_rotation:[0.2081f,-0.0007f,0.0238f,0.9778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2832f,-2.55913f,0.0579f],left_rotation:[0.0032f,0.0004f,-0.0018f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2715f,-2.30353f,0.1401f],left_rotation:[0.4148f,0.0068f,0.0301f,0.9094f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
