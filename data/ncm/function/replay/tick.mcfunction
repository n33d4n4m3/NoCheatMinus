#   This program is free software: you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation, either version 3 of the License, or
#   (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful,
#   but WITHOUT ANY WARRANTY; without even the implied warranty of
#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#   GNU General Public License for more details.
#
#   You should have received a copy of the GNU General Public License
#   along with this program.  If not, see <http://www.gnu.org/licenses/>.
#
#
# ...
# Description:  Main tick function for the replay system. Handle position recording, init replay playback, reset
# Author:       n33d4n4m3
# ...



execute as @a if score @s ncmInReplayMode matches 1.. if score @s ncmLeaveGame matches 1.. run function ncm:replay/reset
execute as @a if score @s ncmInReplayMode matches 1.. if score @s ncmDeaths matches 1.. run function ncm:replay/reset

scoreboard players set DataHolder ncmReplayModePlayers 0
execute as @a if score @s ncmInReplayMode matches 1.. run scoreboard players add DataHolder ncmReplayModePlayers 1
execute if score DataHolder ncmReplayModePlayers matches 2.. run tellraw @a[scores={ncmInReplayMode=1..}] [{"text":""},{"text":"NCM","color":"red"},{"text":": Due to race conditions, more than one player made it into the replay mode. All players are no longer in replay mode.","color":"gray"}]
execute if score DataHolder ncmReplayModePlayers matches 2.. run scoreboard players set @a[scores={ncmInReplayMode=1..}] ncmInReplayMode 0
execute as @a if score DataHolder ncmReplayModePlayers matches 0 run tp @e[type=mannequin,team=NCMReplay] 0 0 0
execute as @a if score DataHolder ncmReplayModePlayers matches 0 run kill @e[type=mannequin,team=NCMReplay]

execute as @a at @s if score @s ncmHasSavedReplay matches 1 if score @s ncmLeaveGame matches 1.. run function ncm:replay/checkslot
execute as @a unless score @s ncmReplayStarted matches 1 unless score @s ncmHasSavedReplay matches 1 if score @s ncmLeaveGame matches 1.. run function ncm:replay/reset_with_selector
execute as @a unless score @s ncmReplayStarted matches 1 unless score @s ncmHasSavedReplay matches 1 if score @s ncmDeaths matches 1.. run function ncm:replay/reset_with_selector

execute as @a if score @s ncmDeaths matches 1.. run scoreboard players set @s ncmReplayStarted 0
execute as @a if score @s ncmLeaveGame matches 1.. run scoreboard players set @s ncmReplayStarted 0

execute as @a if score @s ncmReplayFlag matches 1 unless score @s ncmReplayStoreTick matches 1..98 run scoreboard players set @s ncmReplayFlag 2
execute as @a if score @s ncmReplayFlag matches 2 if score @s ncmReplayStoreTick matches 1..98 run scoreboard players set @s ncmReplayFlag 1

execute as @a unless score @s ncmReplayStarted matches 1 run scoreboard players set @s ncmReplayStartCounter 0
execute as @a if score @s ncmReplayStarted matches 1 run scoreboard players add @s ncmReplayStartCounter 1

execute as @a if score @s ncmReplayStartCounter matches 1 run title @s times 0t 10s 0t
execute as @a if score @s ncmReplayStartCounter matches 1 run title @s title [{"text":"3"}]
execute as @a if score @s ncmReplayStartCounter matches 1 run title @s subtitle [{"text":""},{"text":"Press ","color":"gray"},{"color":"yellow","keybind":"key.sneak"},{"text":" to enter 3rd person.","color":"gray"}]


execute as @a if score @s ncmReplayStartCounter matches 21 run title @s title [{"text":"2"}]
execute as @a if score @s ncmReplayStartCounter matches 21 run title @s subtitle [{"text":""},{"text":"Press ","color":"gray"},{"color":"yellow","keybind":"key.sneak"},{"text":" to enter 3rd person.","color":"gray"}]



execute as @a if score @s ncmReplayStartCounter matches 41 run title @s title [{"text":"1"}]
execute as @a if score @s ncmReplayStartCounter matches 41 run title @s subtitle [{"text":""},{"text":"Press ","color":"gray"},{"color":"yellow","keybind":"key.sneak"},{"text":" to enter 3rd person.","color":"gray"}]

execute as @a if score @s ncmReplayStartCounter matches 60 run title @s reset

execute as @a if score @s ncmReplayTick matches 1.. if score @s ncmReplayStartCounter matches 60.. run function ncm:replay/before_flag with storage ncm:replay
execute as @a if score @s ncmReplayAfterFlagTick matches 1.. run function ncm:replay/after_flag with storage ncm:replay



execute as @a if score @s ncmReplayFlag matches 1.. if score @s ncmHasSavedReplay matches 1 run scoreboard players set @s ncmReplayFlag 0
execute as @a if score @s ncmReplayFlag matches 1.. if score @s ncmInReplayMode matches 1.. run scoreboard players set @s ncmReplayFlag 0


execute store success score DataHolder ncmReplayDeleteNameSet run data get storage ncm:replay delete
execute if score DataHolder ncmReplayDeleteNameSet matches 1 run function ncm:replay/delete with storage ncm:replay



execute store success score DataHolder ncmReplayNameSet run data get storage ncm:replay name
execute unless entity @a[scores={ncmInReplayMode=2}] if score DataHolder ncmReplayNameSet matches 1 run tellraw @a[scores={ncmOperator=1..}] [{"text":""},{"text":"NCM","color":"red"},{"text":": An operator attempted to start a replay without being in replay mode or left the game or died while watching the replay.","color":"gray"}]
execute unless entity @a[scores={ncmInReplayMode=2}] if score DataHolder ncmReplayNameSet matches 1 run data remove storage ncm:replay name


execute as @a if score @s ncmInReplayMode matches 2 if score DataHolder ncmReplayNameSet matches 1 run function ncm:replay/checkname with storage ncm:replay

execute as @a if score @s ncmInReplayMode matches 2 unless score @s ncmReplayStarted matches 1 run scoreboard players add @s ncmReplayTimeInReplayMode 1

execute as @a if score @s ncmReplayTimeInReplayMode matches 200 unless score @s ncmReplayStarted matches 1 run tellraw @s [{"text":""},{"text":"NCM","color":"red"},{"text":": You are no longer in replay mode. (Timeout)","color":"gray"}]
execute as @a if score @s ncmReplayTimeInReplayMode matches 200 unless score @s ncmReplayStarted matches 1 run scoreboard players set @s ncmInReplayMode 0
execute as @a if score @s ncmReplayTimeInReplayMode matches 200 unless score @s ncmReplayStarted matches 1 unless score @s ncmHasSavedReplay matches 1 run function ncm:replay/reset_with_selector
execute as @a if score @s ncmReplayTimeInReplayMode matches 200 run scoreboard players reset @s ncmReplayTimeInReplayMode


execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 store result score @s ncmReplayXBeforeStart run data get entity @s Pos[0] 1000
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 store result score @s ncmReplayYBeforeStart run data get entity @s Pos[1] 1000
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 store result score @s ncmReplayZBeforeStart run data get entity @s Pos[2] 1000
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 store result score @s ncmReplayYawBeforeStart run data get entity @s Rotation[0] 1000
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 store result score @s ncmReplayPitchBeforeStart run data get entity @s Rotation[1] 1000
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 store result score @s ncmReplayGamemodeBeforeStart run data get entity @s playerGameType 1
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 run gamemode spectator
execute as @a at @s if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 run function ncm:replay/spawn with storage ncm:replay
execute as @a at @s if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 run spectate @e[limit=1,type=mannequin,team=NCMReplay]
# Position and game mode changed.
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 run function ncm:base/playerdata
execute as @a if score @s ncmInReplayMode matches 2 if score @s ncmReplayNameCheckPassed matches 1 unless score @s ncmReplayStarted matches 1 run function ncm:replay/before_flag with storage ncm:replay

execute as @a if score @s ncmReplayStoreTick matches 0 run scoreboard players set @s ncmReplayStoreTick 100

execute as @a unless score @s ncmReplayStoreTick matches 1.. run scoreboard players set @s ncmReplayStoreTick 100
execute as @a unless score @s ncmReplayAfterFlagStoreTick matches 1.. if score @s ncmReplayFlag matches 0 unless score @s ncmHasSavedReplay matches 1 run scoreboard players set @s ncmReplayAfterFlagStoreTick 1



# Before the flag.
execute as @a unless score @s ncmInReplayMode matches 1.. unless score @s ncmReplayFlag matches 1 unless score @s ncmHasSavedReplay matches 1 if score @s ncmReplayStoreTick matches 1..100 run function ncm:replay/record {type:"",counter:"ncmReplayStoreTick"}
# After the flag.
execute as @a unless score @s ncmInReplayMode matches 1.. if score @s ncmReplayFlag matches 1 unless score @s ncmHasSavedReplay matches 1 if score @s ncmReplayAfterFlagStoreTick matches 1..100 run function ncm:replay/record {type:"AfterFlag",counter:"ncmReplayAfterFlagStoreTick"}



execute as @a at @s if score @s ncmReplayAfterFlagStoreTick matches 100 if score @s ncmReplayFlag matches 1 run function ncm:replay/flag_100
execute as @a if score @s ncmReplayAfterFlagStoreTick matches 100 run scoreboard players set @s ncmReplayAfterFlagStoreTick 0

execute as @a unless score @s ncmInReplayMode matches 1.. unless score @s ncmReplayFlag matches 1 unless score @s ncmHasSavedReplay matches 1 if score @s ncmReplayStoreTick matches 1.. run scoreboard players remove @s ncmReplayStoreTick 1
execute as @a if score @s ncmReplayFlag matches 1 run scoreboard players add @s ncmReplayAfterFlagStoreTick 1
execute as @a if score @s ncmReplayDamageTaken matches 1.. run scoreboard players set @s ncmReplayDamageTaken 0