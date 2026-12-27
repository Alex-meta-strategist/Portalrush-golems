# Cognegrès, animation « walk », pose 11
scoreboard players set @s moteur.pose 105
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.8546f,-1.01404f,0.2846f],left_rotation:[0.0325f,0.0304f,-0.0855f,0.9953f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.8169f,-1.00934f,0.2426f],left_rotation:[0.1232f,-0.0102f,0.1026f,0.987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1569f,-1.69414f,0.2777f],left_rotation:[-0.1601f,-0.0463f,0.0937f,0.9815f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3039f,-2.09494f,0.0495f],left_rotation:[-0.1684f,-0.0098f,0.0223f,0.9854f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2582f,-2.07004f,0.1244f],left_rotation:[-0.4135f,-0.0188f,0.0272f,0.9099f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2801f,-2.39664f,0.0917f],left_rotation:[0.0004f,0.0004f,-0.0002f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
