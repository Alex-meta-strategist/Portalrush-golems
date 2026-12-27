# Crocaille, animation « walk », pose 6
scoreboard players set @s moteur.pose 96
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3135f,-1.24183f,0.5552f],left_rotation:[-0.4562f,0.0178f,-0.0269f,0.8893f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3087f,-1.24523f,-0.7329f],left_rotation:[-0.1195f,0.0018f,-0.0004f,0.9928f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
