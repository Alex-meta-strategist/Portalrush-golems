# Murmuroche, animation « walk », pose 8
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0033f,-0.31935f,0.2625f],left_rotation:[0.0955f,0.0884f,0.0139f,0.9914f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
