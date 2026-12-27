# Murmuroche, animation « pilier », pose 15
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-2.42832f,0.3289f],left_rotation:[-0.382f,0f,0f,0.9241f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
