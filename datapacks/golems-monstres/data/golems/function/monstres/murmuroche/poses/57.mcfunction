# Murmuroche, animation « idle », pose 18
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.8972f,-1.81222f,0.7005f],left_rotation:[-0.4691f,0.0449f,-0.0851f,0.8779f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
