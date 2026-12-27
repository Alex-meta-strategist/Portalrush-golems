# Rouleroc, animation « idle », pose 9
scoreboard players set @s moteur.pose 39
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0006f,-0.56101f,0.0313f],left_rotation:[0.0201f,-0.0089f,-0.0279f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
