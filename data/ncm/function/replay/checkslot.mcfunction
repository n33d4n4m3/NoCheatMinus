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
# Description:  This function resets the saved replay of a player, if it is missing in the storage.
# Author:       n33d4n4m3
# ...

function ncm:replay/playername
execute store result storage ncm:record slot int 1 run scoreboard players get @s ncmReplaySlotSave
function ncm:replay/compareslot with storage ncm:record

execute unless score @s ncmHasSavedReplay matches 1 run function ncm:replay/reset_with_selector
