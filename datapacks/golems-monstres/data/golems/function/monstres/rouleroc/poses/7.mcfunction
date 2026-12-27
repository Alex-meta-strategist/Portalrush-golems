# Rouleroc, animation « coup_de_boule », pose 7
scoreboard players set @s moteur.pose 8
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.55742f,0.1666f],left_rotation:[0.0898f,0f,0f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
