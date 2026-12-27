# Murmuroche, animation « idle », pose 6
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.0028f,-0.36944f,0.0283f],left_rotation:[0.0104f,-0.0824f,-0.0058f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
