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
# Description:  Macro function for comparing the name in a replay slot with the name of the player.
# Author:       n33d4n4m3
# ...

$execute unless data storage ncm:replay slot$(slot) run return run scoreboard players reset @s ncmHasSavedReplay
# No name (player is dead).
execute unless data storage ncm:record name run return 0
$execute store success score @s ncmCalc run data modify storage ncm:record name set from storage ncm:replay slot$(slot)
# Slot belongs to another player.
execute if score @s ncmCalc matches 1 run scoreboard players reset @s ncmHasSavedReplay
