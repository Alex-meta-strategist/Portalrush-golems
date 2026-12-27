# Gravéternel, animation « piliers », pose 17
scoreboard players set @s moteur.pose 103
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-3.34836f,0.0888f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.5f,-3.94766f,0.1259f],left_rotation:[0.3095f,0f,0f,0.9509f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
