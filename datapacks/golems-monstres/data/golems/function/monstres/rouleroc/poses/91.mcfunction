# Rouleroc, animation « spawn », pose 11
scoreboard players set @s moteur.pose 92
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.49407f,0.0308f],left_rotation:[0.0911f,0f,0f,-0.9958f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7476f,-0.40257f,0.2433f],left_rotation:[-0.3964f,0.1392f,-0.3006f,0.8562f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7476f,-0.40257f,0.2433f],left_rotation:[-0.3964f,-0.1392f,0.3006f,0.8562f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.2688f,-1.13717f,0.0938f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.2688f,-1.13717f,0.0938f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
