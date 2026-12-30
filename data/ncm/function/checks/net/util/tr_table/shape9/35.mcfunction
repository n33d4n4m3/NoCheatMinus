execute positioned ~-1 ~-1 ~-2 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:-1,y:-1,z:-2}
execute positioned ~-1 ~-1 ~-1 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:-1,y:-1,z:-1}
execute positioned ~-1 ~0 ~-2 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:-1,y:0,z:-2}
execute positioned ~-1 ~0 ~-1 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:-1,y:0,z:-1}
execute positioned ~0 ~-1 ~0 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:0,y:-1,z:0}
execute positioned ~0 ~-1 ~1 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:0,y:-1,z:1}
execute positioned ~0 ~0 ~0 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:0,y:0,z:0}
execute positioned ~0 ~0 ~1 if predicate ncm:tr_buried run function ncm:checks/net/util/tr_add {x:0,y:0,z:1}
