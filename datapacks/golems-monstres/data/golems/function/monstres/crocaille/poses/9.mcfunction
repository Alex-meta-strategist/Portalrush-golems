# Crocaille, animation « bite », pose 9
scoreboard players set @s moteur.pose 10
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0093f,-0.4506f,1.1728f],left_rotation:[-0.0069f,0.0189f,0.0204f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0192f,-0.7344f,1.1784f],left_rotation:[-0.003f,0.0177f,0.0159f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
