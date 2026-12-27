# Gravéternel, animation « idle », pose 5
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-1.3693f,-2.90696f,0.7853f],left_rotation:[-0.3985f,0.0421f,-0.0605f,0.9142f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
