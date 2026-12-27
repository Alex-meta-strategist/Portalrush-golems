# Rouleroc, animation « pounce_prepare », pose 5
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.63027f,-0.1741f],left_rotation:[0.8405f,0f,0f,-0.5419f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.66627f,-0.1231f],left_rotation:[0.9705f,0f,0f,-0.2411f],scale:[1.0418f,1.0418f,1.0418f],right_rotation:[0f,0f,0f,1f]}}
