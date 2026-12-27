# Murmuroche, animation « walk », pose 9
scoreboard players set @s moteur.pose 105
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1476f,-2.58664f,-0.1992f],left_rotation:[0.0558f,0.0023f,-0.0018f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
