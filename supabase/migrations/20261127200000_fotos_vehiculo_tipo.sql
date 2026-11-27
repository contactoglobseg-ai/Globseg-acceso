-- =============================================================================
-- Cambio de vehículo: cinco fotos siempre (27-11-2026)
--
-- Al pasar la camioneta ahora se sacan siempre cinco fotos —frente, lateral
-- izquierdo, lateral derecho, trasera e interior—, haya daño o no. Las del
-- daño siguen aparte. Esta columna dice qué muestra cada foto.
--
-- Solo AGREGA una columna. Las fotos que ya existen eran todas de daños, así
-- que quedan marcadas como 'dano'. No borra nada.
-- =============================================================================

alter table fotos_vehiculo add column if not exists tipo text not null default 'dano';

alter table fotos_vehiculo drop constraint if exists fotos_vehiculo_tipo_check;
alter table fotos_vehiculo add constraint fotos_vehiculo_tipo_check
  check (tipo in ('frente', 'lateral_izq', 'lateral_der', 'trasera', 'interior', 'dano'));

comment on column fotos_vehiculo.tipo is
  'Qué muestra la foto: uno de los cinco lados que se fotografían siempre, o «dano» si es de un daño.';
