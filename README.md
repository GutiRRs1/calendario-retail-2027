# Calendario retail 2027

Calendario interactivo de fechas clave del retail en 11 países de América Latina: Argentina, Chile, Colombia, El Salvador, Guatemala, Honduras, México, Nicaragua, Panamá, Perú y República Dominicana.

- Filtra por uno o varios países.
- Vistas por mes, trimestre (Q1 a Q4) y año.
- Cada fecha abre una tarjeta con qué es el evento y su uso en retail.
- Las fechas estimadas o por confirmar llevan el aviso «Fecha sujeta a cambios».

`index.html` es un solo archivo y funciona sin conexión.

## Editar las fechas

1. Cambia `src/eventos.txt`. Cada línea es un evento: inicio (MMDD), fin (MMDD), nombre, países, tipo, sujeta a cambios (0 o 1), qué es, uso en retail y sustento, separados por `|`.
2. Ejecuta `powershell -File build.ps1` para regenerar `index.html`.