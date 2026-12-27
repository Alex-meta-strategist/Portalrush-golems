# Crocaille, animation « walk », pose 4
scoreboard players set @s moteur.pose 94
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3159f,-1.12075f,0.3068f],left_rotation:[-0.5109f,0.0517f,-0.0308f,0.8575f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3144f,-1.24015f,0.5874f],left_rotation:[-0.04f,0.0004f,-0.0004f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0125f,-0.66045f,-1.2095f],left_rotation:[0.1121f,0.229f,-0.0477f,0.9658f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3104f,-1.28005f,-0.492f],left_rotation:[-0.2326f,0.001f,-0.0006f,0.9726f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3105f,-1.36635f,-0.3494f],left_rotation:[-0.1f,0.0008f,0.0001f,0.995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
