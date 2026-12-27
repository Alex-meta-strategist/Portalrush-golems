# Murmuroche, animation « pilier », pose 6
scoreboard players set @s moteur.pose 69
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.15991f,-0.5407f],left_rotation:[-0.1423f,0f,0f,0.9898f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7847f,-0.97831f,-0.3542f],left_rotation:[-0.9933f,-0.1074f,0.0403f,0.0147f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0644f,0.27569f,-0.7216f],left_rotation:[-0.9504f,-0.1149f,0.006f,-0.2891f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7847f,-0.97831f,-0.3542f],left_rotation:[-0.9933f,0.1074f,-0.0403f,0.0147f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0644f,0.27569f,-0.7216f],left_rotation:[-0.9504f,0.1149f,-0.006f,-0.2891f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.27831f,-0.62f],left_rotation:[-0.1843f,0f,0f,0.9829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function golems:monstres/murmuroche/coup/pilier_8
