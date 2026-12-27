# Murmuroche, animation « pilier », pose 14
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-2.68203f,0.3099f],left_rotation:[0.1698f,0f,0f,0.9855f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-2.92323f,0.1047f],left_rotation:[0.6192f,0f,0f,0.7852f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-2.40193f,0.3055f],left_rotation:[-0.2331f,0f,0f,0.9725f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
