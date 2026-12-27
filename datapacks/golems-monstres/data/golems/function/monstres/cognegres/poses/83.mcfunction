# Cognegrès, animation « swing », pose 6
scoreboard players set @s moteur.pose 84
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8038f,-1.53966f,0.8431f],left_rotation:[-0.4736f,0.3935f,0.4406f,0.6532f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3692f,-0.69026f,-0.9924f],left_rotation:[-0.2049f,0.1199f,0.826f,0.5112f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
