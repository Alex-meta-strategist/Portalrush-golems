# Rouleroc, animation « run », pose 5
scoreboard players set @s moteur.pose 80
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0057f,-0.6755f,0.0391f],left_rotation:[-0.1624f,-0.0053f,0.0053f,-0.9867f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
