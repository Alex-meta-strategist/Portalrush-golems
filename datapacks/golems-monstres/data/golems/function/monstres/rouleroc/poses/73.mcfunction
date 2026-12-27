# Rouleroc, animation « pounce_prepare », pose 6
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.66776f,-0.125f],left_rotation:[0f,0f,0f,-1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.66776f,-0.1529f],left_rotation:[0f,0f,0f,-1f],scale:[1.06f,1.06f,1.06f],right_rotation:[0f,0f,0f,1f]}}
