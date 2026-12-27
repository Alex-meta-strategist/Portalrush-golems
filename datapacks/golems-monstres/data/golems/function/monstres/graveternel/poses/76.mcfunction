# Gravéternel, animation « idle », pose 8
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-1.3145f,-2.76313f,0.923f],left_rotation:[-0.4747f,0.0521f,-0.0504f,0.8771f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
