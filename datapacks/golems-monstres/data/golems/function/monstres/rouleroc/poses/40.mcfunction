# Rouleroc, animation « idle », pose 11
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7375f,-0.67589f,0.0851f],left_rotation:[0.0192f,0.0012f,0.0566f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
