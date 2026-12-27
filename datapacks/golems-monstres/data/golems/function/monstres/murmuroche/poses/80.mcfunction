# Murmuroche, animation « pilier », pose 18
scoreboard players set @s moteur.pose 81
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.14559f,0.0583f],left_rotation:[-0.0018f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9205f,-1.61319f,0.7377f],left_rotation:[-0.4938f,0.0726f,-0.1046f,0.8602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9205f,-1.61319f,0.7377f],left_rotation:[-0.4938f,-0.0726f,0.1046f,0.8602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-2.27719f,0.096f],left_rotation:[-0.2907f,0f,0f,0.9568f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-2.55849f,0.2826f],left_rotation:[-0.2851f,0f,0f,0.9585f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
