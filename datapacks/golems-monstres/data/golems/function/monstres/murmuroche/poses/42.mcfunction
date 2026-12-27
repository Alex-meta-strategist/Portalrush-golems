# Murmuroche, animation « idle », pose 3
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.9f,-1.82997f,0.682f],left_rotation:[-0.4575f,-0.0434f,0.0848f,0.8841f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
