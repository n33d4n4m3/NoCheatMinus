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
# Description: This file writes an ore into the note of its chunk.
# Author:      n33d4n4m3
# ...

$execute unless data storage ncm:tabularasa c."$(cx) $(cz)" in minecraft:overworld run data modify storage ncm:tabularasa c."$(cx) $(cz)" set from block $(cx) -64 $(cz) components."minecraft:custom_data"
$execute unless data storage ncm:tabularasa c."$(cx) $(cz)" run return 0
$data modify storage ncm:tabularasa c."$(cx) $(cz)".p."$(l)" append from storage ncm:tr_tmp e
$execute unless data storage ncm:tabularasa l[{cx:$(cx),cz:$(cz)}] run data modify storage ncm:tabularasa l append value {cx:$(cx),cz:$(cz)}
