# Murmuroche, animation « idle », pose 12
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.0325f,-2.53498f,-0.0519f],left_rotation:[0.0826f,0.0013f,-0.0314f,0.9961f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
