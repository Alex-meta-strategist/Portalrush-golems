# Rouleroc, animation « idle », pose 10
scoreboard players set @s moteur.pose 40
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.562f,0.0032f],left_rotation:[0.0166f,-0.0004f,-0.0262f,0.9995f],scale:[1.01f,1.01f,1.01f],right_rotation:[0f,0f,0f,1f]}}
