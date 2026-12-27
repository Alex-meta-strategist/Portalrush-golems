# Rouleroc, animation « pounce_air », pose 11
scoreboard players set @s moteur.pose 53
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.62147f,-0.0494f],left_rotation:[-0.9988f,0f,0f,-0.0492f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.60317f,-0.0023f],left_rotation:[-0.9239f,0f,0f,0.3827f],scale:[1.06f,1.06f,1.06f],right_rotation:[0f,0f,0f,1f]}}
function golems:monstres/rouleroc/saut/air
