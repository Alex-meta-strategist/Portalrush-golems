# Crocaille, animation « pounce_land », pose 11
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.59564f,0.6562f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3125f,-1.23774f,0.3381f],left_rotation:[-0.243f,0f,0f,0.97f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
