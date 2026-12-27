# Gravéternel, animation « sweep », pose 9
scoreboard players set @s moteur.pose 144
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.052f,-1.12925f,-1.6416f],left_rotation:[-0.2044f,-0.1233f,-0.8316f,0.5015f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.6989f,-0.42795f,-1.0345f],left_rotation:[-0.0956f,-0.2935f,-0.7878f,0.533f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-2.7163f,0.44905f,-0.5146f],left_rotation:[-0.0961f,-0.3033f,-0.7803f,0.5384f],scale:[1.112f,1.112f,1.112f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1797f,-2.49105f,1.2923f],left_rotation:[-0.4774f,-0.393f,-0.446f,0.6471f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
