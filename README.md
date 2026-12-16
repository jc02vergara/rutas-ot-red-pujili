# Rutas OT · Red Pujilí

Geoportal para llegar a las 32 órdenes de trabajo del Contrato 016/2026 (P) – Consorcio Red Pujilí (Latacunga y Pujilí, Cotopaxi) y registrar su estado de campo.

- Enlaces de **Google Maps** y **Waze** desde un origen fijo o personalizado: **GPS del teléfono** (botón «Mi ubicación»), pegar coordenadas o tocar el mapa.
- **Estados por orden** (varios a la vez): Visitado, Capacitado, Cerrado y Con observación; sin marcas queda Pendiente. Más nota de campo. El mapa colorea con el estado más avanzado y marca en rojo las observaciones.
- Estados guardados en el **localStorage** del navegador (`ot-estados`); cada cambio queda en `ot-historial` (últimos 3000).
- Los datos viven solo en ese dispositivo y navegador: usa **Exportar respaldo** / **Importar respaldo** (JSON) para copiarlos a otro equipo o guardarlos.
- Mapa Leaflet con mapas base (gris, calles, satélite, topográfico), capas (áreas, puntos, nombres, línea al destino, recorrido), leyenda con filtro por estado, escala y coordenadas del cursor.
- Ficha por orden con navegación, estado, nota, datos e historial local.
- Recorrido sugerido por tramos (vecino más cercano, máx. 9 paradas por enlace de Google Maps).

Coordenadas: punto representativo del área de implantación SUIA (WGS84). OT31 no tiene geometría.
