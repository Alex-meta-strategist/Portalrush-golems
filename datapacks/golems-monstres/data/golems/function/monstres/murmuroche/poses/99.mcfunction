# Murmuroche, animation « walk », pose 4
scoreboard players set @s moteur.pose 100
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1491f,-2.51039f,-0.1761f],left_rotation:[0.1266f,0.0233f,-0.3104f,0.9419f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
