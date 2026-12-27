# Rouleroc, animation « pounce_air », pose 13
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.58335f,-0.0221f],left_rotation:[-0.9239f,0f,0f,0.3827f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
function golems:monstres/rouleroc/saut/air
