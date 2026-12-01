# Calc_Cloud — Verificador multinube de instancias

![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![uv](https://img.shields.io/badge/uv-entorno-DE5FE9?logo=uv&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-3.1-000000?logo=flask&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-3.1-150458?logo=pandas&logoColor=white)
![openpyxl](https://img.shields.io/badge/openpyxl-3.1-1D6F42?logo=microsoftexcel&logoColor=white)
![Requests](https://img.shields.io/badge/Requests-2.34-FF5733?logo=python&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-implementado-FF9900?logo=amazonwebservices&logoColor=white)

Aplicación web local que procesa un archivo Excel con enlaces a calculadoras de precios
de nube. Por cada enlace obtiene la estimación, extrae los tipos de instancia con sus
cantidades, clasifica el procesador (Intel / AMD / Graviton) y exporta un Excel
resumido.

Está pensada como multinube (tres proveedores), pero actualmente solo **AWS está
implementado y funcional**. La interfaz incluye un selector de proveedor; Azure y GCP
todavía no tienen lógica de obtención ni de parseo.

## Índice

- [Interfaz](#interfaz)
- [Requisitos](#requisitos)
- [Instalación](#instalación)
- [Uso](#uso)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Cómo funciona](#cómo-funciona)
- [Limitaciones conocidas](#limitaciones-conocidas)

## Interfaz

![Interfaz de Calc_Cloud](docs/images/interfaz.png)

## Requisitos

- [uv](https://docs.astral.sh/uv/). `install.bat` lo instala si falta. No hace falta
  instalar Python a mano: uv descarga Python 3.12 (fijado en `.python-version`) y crea
  un entorno aislado en `.venv/`, independiente del Python global del sistema.
- Dependencias: Flask, pandas, openpyxl, xlrd y requests (pytest para desarrollo).
  Declaradas con versión fijada en `pyproject.toml`; el árbol completo está congelado
  en `uv.lock`.

## Instalación

1. Copia la carpeta del proyecto a tu equipo.
2. Ejecuta `install.bat` una sola vez: instala uv si falta y crea el entorno con las
   dependencias.

## Uso

1. Ejecuta `run.bat`. Sincroniza el entorno con `uv.lock`, inicia el servidor y abre
   el navegador en http://localhost:5000.
2. Sube el archivo Excel (arrastrar y soltar, o seleccionar).
3. Indica los datos de las columnas:
   - Columna de enlaces: letra de la columna con las URLs de la calculadora.
   - Columna de cliente: letra de la columna con el nombre de empresa o cliente.
   - Fila de encabezado: número de fila donde están los títulos (normalmente 6).
4. Elige el tipo de salida: por empresa, detallado o archivos XPA (un `.xlsx` por
   empresa, comprimidos en un `.zip`; solo incluye instancias Intel).
5. Procesa y descarga el resultado al finalizar (un Excel, o un `.zip` si elegiste
   archivos XPA).

Para desarrollo: `uv run python src/app.py` inicia el servidor y `uv run pytest` corre
las pruebas.

## Estructura del proyecto

```
Calc_Cloud/
├── src/
│   ├── app.py             # Rutas Flask y store de trabajos en memoria
│   ├── excel_processor.py # Lectura del Excel y armado del resumen
│   ├── aws_calculator.py  # Obtención y parseo de estimaciones de AWS
│   └── templates/
│       └── index.html     # Interfaz web de una sola página
├── tests/                 # Pruebas automatizadas
│   └── conftest.py        # Agrega src/ al path para las pruebas
├── docs/                  # Documentación
│   └── images/            # Capturas de la interfaz para el README
├── examples/              # Archivos de entrada para verificación manual
├── pyproject.toml         # Dependencias directas con versión fijada
├── uv.lock                # Árbol de dependencias congelado
├── .python-version        # Versión de Python del entorno (3.12)
├── install.bat            # Instala uv y crea el entorno (primera vez)
├── run.bat                # Inicia el servidor y abre el navegador
├── README.md              # Este archivo
└── CLAUDE.md              # Notas de trabajo para asistentes de IA
```

## Cómo funciona

1. Se lee el Excel y se localizan las filas que contienen enlaces de calculadora.
2. Por cada enlace se obtiene la estimación y se recorre su contenido para acumular los
   tipos de instancia y sus cantidades.
3. Cada tipo de instancia se clasifica por procesador según la nomenclatura de AWS.
4. Los resultados se agrupan según el resumen elegido y se exportan a un Excel.

El procesamiento corre en segundo plano por cada trabajo; la interfaz consulta el avance
mediante sondeo periódico. El almacenamiento de trabajos es en memoria y para un solo
usuario: reiniciar el servidor pierde los trabajos en curso.

## Limitaciones conocidas

- Solo AWS está implementado; el selector de proveedor aún no habilita Azure ni GCP.
