# Murmuroche, animation « idle », pose 10
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.9026f,-1.5874f,0.7395f],left_rotation:[-0.4778f,0.0536f,-0.0898f,0.8722f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
