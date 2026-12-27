# Murmuroche, animation « idle », pose 8
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.032f,-2.62492f,-0.0009f],left_rotation:[-0.0914f,0.0028f,-0.0554f,0.9943f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
