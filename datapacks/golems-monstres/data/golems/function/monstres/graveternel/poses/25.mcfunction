# Gravéternel, animation « death », pose 5
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.045f,-0.84324f,-0.0539f],left_rotation:[-0.2368f,-0.0178f,0.0052f,0.9714f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5575f,-2.35174f,1.0703f],left_rotation:[-0.6215f,0.1957f,-0.1747f,0.7382f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2238f,-1.91874f,2.0611f],left_rotation:[-0.4545f,0.1551f,-0.2116f,0.8513f],scale:[1.0879f,1.0879f,1.0879f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.1002f,-2.50284f,0.398f],left_rotation:[-0.3845f,-0.0445f,0.3323f,0.8601f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.658 ~ #minecraft:air run tp @s ~ ~-0.5 ~
