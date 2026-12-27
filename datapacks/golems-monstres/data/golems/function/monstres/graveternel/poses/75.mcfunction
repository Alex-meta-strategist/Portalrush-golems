# Gravéternel, animation « idle », pose 7
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.3272f,-2.92794f,1.982f],left_rotation:[-0.2219f,0.0388f,-0.0727f,0.9716f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[1.4815f,-3.02884f,0.3825f],left_rotation:[-0.178f,-0.0127f,0.0855f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
