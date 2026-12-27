# Crocaille, animation « idle », pose 7
scoreboard players set @s moteur.pose 53
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.0225f,-0.46257f,1.155f],left_rotation:[-0.0037f,-0.0362f,-0.0176f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
