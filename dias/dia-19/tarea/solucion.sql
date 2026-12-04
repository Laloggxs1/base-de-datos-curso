-- Tarea 19 — Extensión de Jerarquía explícita de unidades de revisión
-- Jesús Eduardo Capetillo Castillo
-- Solución rehecha con base en la clave de Moodle.

WITH RECURSIVE lineage AS (
 SELECT unit_id,parent_unit_id,unit_name,0 AS depth
 FROM core.review_units WHERE unit_id=4
 UNION ALL
 SELECT parent.unit_id,parent.parent_unit_id,parent.unit_name,lineage.depth+1
 FROM core.review_units parent JOIN lineage ON lineage.parent_unit_id=parent.unit_id
 WHERE lineage.depth < 10
)
SELECT unit_id,unit_name,depth FROM lineage ORDER BY depth;
