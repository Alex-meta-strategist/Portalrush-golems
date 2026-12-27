# Rouleroc, animation « spawn », pose 6
scoreboard players set @s moteur.pose 87
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.10163f,0.0114f],left_rotation:[0.5639f,0f,0f,-0.8259f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.28073f,0.0022f],left_rotation:[0.4163f,0f,0f,-0.9092f],scale:[1.0714f,1.0714f,1.0714f],right_rotation:[0f,0f,0f,1f]}}
