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
# Description:  This function gets fired whenever the resources of Datapacks get reloaded. It contains essential command routines for loading up NoCheatMinus and its configuration correctly.
# Author:   n33d4n4m3
# ...

# Check if NoCheatMinus is installed already. If it isn't, set up essential objectives.
schedule function ncm:user/currentconfig 5s
function ncm:base/install

# Saved replays without a slot
execute as @a at @s if score @s ncmHasSavedReplay matches 1 run function ncm:replay/checkslot
