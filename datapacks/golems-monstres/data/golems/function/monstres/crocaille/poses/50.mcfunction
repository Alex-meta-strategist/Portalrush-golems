# Crocaille, animation « idle », pose 5
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.0605f,-0.43839f,1.1517f],left_rotation:[-0.0074f,0.0504f,-0.0129f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
