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
# Description: This file deletes the buried ores of a section.
# Author:      n33d4n4m3
# ...

# Check the chunks around
scoreboard players set #a ncmTR 0
execute if loaded ~-16 ~ ~-16 if loaded ~-16 ~ ~ if loaded ~-16 ~ ~16 if loaded ~ ~ ~-16 if loaded ~ ~ ~ if loaded ~ ~ ~16 if loaded ~16 ~ ~-16 if loaded ~16 ~ ~ if loaded ~16 ~ ~16 run scoreboard players set #a ncmTR 1
execute if score #a ncmTR matches 0 run return run scoreboard players set #job ncmTR 0

# Delete ores
place feature {"type":"minecraft:overlay","features":[{"feature":{"type":"minecraft:replace_single_block","targets":[{"target":{"predicate_type":"minecraft:tag_match","tag":"ncm:tr_stone_ores"},"state":"minecraft:stone"},{"target":{"predicate_type":"minecraft:tag_match","tag":"ncm:tr_deep_ores"},"state":"minecraft:deepslate"}]},"placement":[{"type":"minecraft:cuboid","xz_size":16,"y_size":16},{"type":"minecraft:block_predicate_filter","predicate":{"type":"minecraft:all_of","predicates":[{"type":"minecraft:matching_block_tag","tag":"ncm:tr_ores","offset":[0,0,0]},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_clear","offset":[1,0,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_clear","offset":[-1,0,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_clear","offset":[0,1,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_clear","offset":[0,-1,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_clear","offset":[0,0,1]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_clear","offset":[0,0,-1]}},{"type":"minecraft:any_of","predicates":[{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_raw","offset":[0,0,0]}},{"type":"minecraft:all_of","predicates":[{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_raw","offset":[1,0,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_raw","offset":[-1,0,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_raw","offset":[0,1,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_raw","offset":[0,-1,0]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_raw","offset":[0,0,1]}},{"type":"minecraft:not","predicate":{"type":"minecraft:matching_block_tag","tag":"ncm:tr_raw","offset":[0,0,-1]}}]}]}]}}]}]} ~ ~ ~

# Next section
scoreboard players add #y ncmTR 1
execute unless score #y ncmTR matches 20.. run return 0

# Mark the chunk as done
setblock ~ -64 ~ minecraft:command_block{components:{"minecraft:custom_data":{r:{}}}} strict
data modify storage ncm:tabularasa d append from storage ncm:tr_tmp w.x
data modify storage ncm:tabularasa d append from storage ncm:tr_tmp w.z
scoreboard players set #job ncmTR 0
scoreboard players add #done ncmTR 1
