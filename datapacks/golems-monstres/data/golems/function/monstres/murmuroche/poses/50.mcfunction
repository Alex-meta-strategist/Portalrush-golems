# Murmuroche, animation « idle », pose 11
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.009f,-0.19779f,0.0205f],left_rotation:[0.0056f,0.2124f,0.0137f,0.9771f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
