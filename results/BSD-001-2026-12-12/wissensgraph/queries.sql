SELECT COUNT(*) FROM nodes;
SELECT COUNT(*) FROM edges;
SELECT kind, COUNT(*) FROM edges GROUP BY kind;
SELECT edges.src, edges.kind, nodes.status FROM edges JOIN nodes ON edges.src = nodes.id WHERE edges.dst = 'BSD-RANK';
SELECT edges.src, edges.kind FROM edges WHERE edges.dst = 'BSD-LAN';
