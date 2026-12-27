# Gravéternel, animation « sweep », pose 7
scoreboard players set @s moteur.pose 142
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3304f,-1.36557f,-0.0247f],left_rotation:[0.083f,-0.6077f,0.064f,0.7872f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
