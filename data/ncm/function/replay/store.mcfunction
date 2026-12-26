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
# Description: This function stores the recorded tick. Kept short, because macros are parsed on each call.
# Author:      n33d4n4m3
# ...

$scoreboard players operation @s ncmReplay$(type)H$(tick) = @s ncmReplayH
$scoreboard players operation @s ncmReplay$(type)F$(tick) = @s ncmReplayF
$scoreboard players operation @s ncmReplay$(type)M$(tick) = @s ncmReplayM
$scoreboard players operation @s ncmReplay$(type)X$(tick) = @s ncmPlayerData.x1000
$scoreboard players operation @s ncmReplay$(type)Y$(tick) = @s ncmPlayerData.y1000
$scoreboard players operation @s ncmReplay$(type)Z$(tick) = @s ncmPlayerData.z1000
$scoreboard players operation @s ncmReplay$(type)Yaw$(tick) = @s ncmPlayerData.yaw1000
$scoreboard players operation @s ncmReplay$(type)Pitch$(tick) = @s ncmPlayerData.pitch1000
