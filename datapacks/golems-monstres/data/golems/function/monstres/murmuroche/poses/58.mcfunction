# Murmuroche, animation « idle », pose 19
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0096f,-0.38121f,-0.0194f],left_rotation:[-0.0096f,0.2154f,0.0103f,0.9764f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
