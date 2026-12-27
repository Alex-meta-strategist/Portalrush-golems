# Gravéternel, animation « idle », pose 15
scoreboard players set @s moteur.pose 84
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.3744f,-2.91096f,0.7712f],left_rotation:[-0.3972f,0.0375f,-0.0603f,0.915f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
