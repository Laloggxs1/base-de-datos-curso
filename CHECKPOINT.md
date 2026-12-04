# Checkpoint de continuidad

`Checkpoint-OmniBank.sql` prepara las tablas y datos de práctica para los días 9–14. Ejecutarlo una sola vez en una base nueva y vacía; se detiene si el esquema core ya existe. No ejecutarlo después de los scripts de integracion en la misma base.

```sh
psql -v ON_ERROR_STOP=1 -d omnibank_practica -f Checkpoint-OmniBank.sql
```

Después ejecutar el archivo solucion.sql del trabajo que se quiera comprobar. El estado inicial es 4 clientes, 5 cuentas y 4 movimientos; el saldo de ACCT-1001 es 4950. Los eventos tienen fechas de septiembre de 2026 para los ejercicios temporales.

El [checkpoint utilizado en este repositorio](Checkpoint-OmniBank.sql) conserva sus comentarios de origen. El [curso de Bases de Datos en Moodle](https://moodle.umsa.edu.mx/course/view.php?id=621) contiene los materiales y las claves de los ejercicios. Los scripts de integracion siguen disponibles como la versión de práctica utilizada para los días 1–10; su fixture usa otras fechas y algunos identificadores/tipos de cuenta diferentes.

Comprobación local: checkpoint ejecutado desde cero en PGlite 0.5.8 y ocho scripts de los días 11–14 ejecutados correctamente. Se verificaron el porcentaje de cuentas inactivas (20), cuatro eventos en los reportes temporales, un evento superior al promedio de su cuenta, cuentas sin eventos, el efecto de NULL en NOT IN, cuatro cuentas activas y volumen 800 en las CTE, un par de movimientos en 48 horas, siete combinaciones de producto ausentes y tres cuentas activas sin depósito. Esto no mide rendimiento ni concurrencia en un servidor real.

## Continuidad de los días 15–28

Desde una base de práctica nueva, ejecutar este checkpoint y luego los SQL de los días 15 a 28 en orden, primero la actividad y después la tarea. El día 16 agrega dos eventos de octubre. Se necesitan permisos para crear esquemas y el rol de práctica del día 27.

La secuencia de 28 scripts se ejecutó en PGlite 0.5.8 (motor PostgreSQL 18.3). El resumen final devolvió cuatro clientes, cinco cuentas, seis movimientos y volumen bruto 1000, en coincidencia con la fuente.
