# AutoRent Nicaragua — Sistema de Gestión de Alquiler de Vehículos

Caso de estudio desarrollado para la asignatura **Programación de Escritorio** (Universidad Americana — UAM) utilizando **PostgreSQL 18**, **Jaspersoft Studio 7.0.8** y **JasperReports 7.0.8**.

- **Estudiante:** Rafael Amador Pérez
- **Docente:** Freddy Luis López Barrios

## Estructura del repositorio

```text
AutoRentNicaragua/
├── INFORME_AutoRent_Nicaragua.md                     # Informe académico en Markdown
├── INFORME_AutoRent_Nicaragua.docx                   # Informe académico UAM en Word
├── INFORME_AutoRent_Nicaragua.pdf                    # Informe académico UAM en PDF (18 págs.)
├── sql/
│   ├── 01_schema.sql                                 # Tablas, PKs, UNIQUE, CHECK, DEFAULT, FKs e índices
│   ├── 02_seed_data.sql                              # Datos de prueba (8 clientes, 5 vehículos, 9 contratos)
│   ├── 03_queries_reportes.sql                       # Consultas SQL de los Reportes 1 y 2
│   └── 04_pruebas_restricciones.sql                  # 7 pruebas automatizadas de integridad
├── reports/
│   ├── AutoRentNicaragua_PostgreSQL.example.jrdax    # Plantilla de Data Adapter JDBC (sin credenciales)
│   ├── reporte_general_alquileres.jrxml              # Reporte 1: Reporte general de alquileres
│   ├── reporte_historial_vehiculo.jrxml              # Reporte 2: Historial por vehículo (Parameter P_ID_VEHICULO)
│   └── images/
│       ├── autorent_logo.png
│       └── vehiculo_sedan.png
├── output/
│   ├── reporte_general_alquileres.jasper
│   ├── Reporte_General_Alquileres.pdf
│   ├── reporte_historial_vehiculo.jasper
│   ├── Reporte_Historial_Vehiculo_1.pdf
│   └── Reporte_Historial_Vehiculo_3.pdf
├── evidencias/
│   └── capturas/                                     # 12 capturas reales de PostgreSQL 18 y Jaspersoft Studio 7.0.8
└── tools/
    └── CompileReports.java                           # Utilidad opcional (lee DB_URL, DB_USER, DB_PASSWORD)
```

## Ejecución rápida

1. **Crear y poblar la base de datos en PostgreSQL 18:**
   ```bash
   psql -U postgres -c "CREATE DATABASE autorent_nicaragua ENCODING 'UTF8';"
   psql -U postgres -d autorent_nicaragua -f sql/01_schema.sql
   psql -U postgres -d autorent_nicaragua -f sql/02_seed_data.sql
   psql -U postgres -d autorent_nicaragua -f sql/04_pruebas_restricciones.sql
   ```
2. **Abrir en Jaspersoft Studio 7.0.8:**
   - Copiar `reports/AutoRentNicaragua_PostgreSQL.example.jrdax` como `reports/AutoRentNicaragua_PostgreSQL.jrdax` (ignorado por Git) y configurar tu contraseña local de PostgreSQL.
   - Abrir `reports/reporte_general_alquileres.jrxml` o `reports/reporte_historial_vehiculo.jrxml` y ejecutar **Preview** (en el Reporte 2 ingresar el parámetro `P_ID_VEHICULO`, p. ej. `1` o `3`).
