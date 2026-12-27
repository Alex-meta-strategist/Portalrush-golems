# Cognegrès, animation « punch », pose 4
scoreboard players set @s moteur.pose 40
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5119f,-0.0459f,-0.891f],left_rotation:[-0.8667f,0.0554f,-0.2972f,-0.3968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
