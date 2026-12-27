# Murmuroche, animation « souffle », pose 5
scoreboard players set @s moteur.pose 88
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.1347f,-0.52922f,-0.9785f],left_rotation:[-0.2148f,-0.123f,-0.8657f,0.4351f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8245f,-1.30792f,0.8709f],left_rotation:[-0.5149f,-0.3639f,-0.4904f,0.6017f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
