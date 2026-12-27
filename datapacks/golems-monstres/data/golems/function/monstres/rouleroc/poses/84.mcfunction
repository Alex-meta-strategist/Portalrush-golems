# Rouleroc, animation « spawn », pose 4
scoreboard players set @s moteur.pose 85
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.02715f,0.0153f],left_rotation:[0.5174f,0f,0f,-0.8558f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.12385f,0.0011f],left_rotation:[0.5764f,0f,0f,-0.8171f],scale:[1.078f,1.078f,1.078f],right_rotation:[0f,0f,0f,1f]}}
