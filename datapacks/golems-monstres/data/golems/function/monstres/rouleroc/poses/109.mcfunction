# Rouleroc, animation « walk », pose 5
scoreboard players set @s moteur.pose 106
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.027f,-0.67599f,0.0117f],left_rotation:[0.6001f,-0.0175f,-0.0303f,0.7992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0252f,-0.64569f,0.0012f],left_rotation:[0.6001f,-0.0175f,-0.0303f,0.7992f],scale:[1.02f,1.02f,1.02f],right_rotation:[0f,0f,0f,1f]}}
