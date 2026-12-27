# Murmuroche, animation « pilier », pose 10
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.18377f,-0.3114f],left_rotation:[-0.2192f,0f,0f,0.9757f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9907f,-0.33757f,-1.1398f],left_rotation:[-0.8617f,-0.1215f,-0.0094f,-0.4926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9907f,-0.33757f,-1.1398f],left_rotation:[-0.8617f,0.1215f,0.0094f,-0.4926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
