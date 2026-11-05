# Rutas OT · Red Pujilí

Página para llegar a las 32 órdenes de trabajo del Contrato 016/2026 (P) – Consorcio Red Pujilí (Latacunga y Pujilí, Cotopaxi) y registrar su estado de campo.

- Enlaces de **Google Maps** y **Waze** desde un origen fijo o personalizado (pegar coordenadas o tocar el mapa).
- **Estado por orden**: Pendiente, Visitado, Capacitado, Cerrado, Con observación, más nota de campo.
- Estados guardados en **Supabase** (`ot_estados`) con tiempo real; cada cambio queda en `ot_historial`.
- Recorrido sugerido por tramos (vecino más cercano, máx. 9 paradas por enlace de Google Maps).

Coordenadas: punto representativo del área de implantación SUIA (WGS84). OT31 no tiene geometría.

Esquema de base de datos: [`supabase/schema.sql`](supabase/schema.sql).
