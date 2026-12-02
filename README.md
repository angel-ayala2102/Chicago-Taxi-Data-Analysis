# Chicago Taxi Data Analysis | Zuber

[Español](#español) | [English](#english)

## Español

Proyecto académico de análisis de datos sobre el mercado de taxis en Chicago durante noviembre de 2017. El objetivo es identificar patrones de demanda, evaluar el desempeño de los competidores y analizar la relación entre las condiciones meteorológicas y la duración de los viajes para Zuber, una empresa ficticia de viajes compartidos.

### Metodología

- **Extracción:** web scraping de registros meteorológicos con Requests y BeautifulSoup; seis consultas SQL sobre tablas de viajes, vehículos, barrios y clima.
- **Preparación y análisis:** limpieza de los resultados CSV, análisis exploratorio con pandas y visualización de la demanda por empresa y barrio.
- **Validación estadística:** prueba de Levene y prueba t bilateral para comparar la duración media de viajes del Loop a O'Hare según las condiciones meteorológicas al inicio del viaje, los sábados.

### Resultados

| Indicador | Resultado |
|---|---:|
| Viajes de Flash Cab (15–16 de noviembre) | 19,558 |
| Viajes de Taxi Affiliation Services (mismo periodo) | 11,422 |
| Promedio de viajes finalizados en Loop | 10,727.47 |
| Promedio de viajes finalizados en River North | 9,523.67 |
| Duración media con lluvia o tormenta | 40.45 min |
| Duración media en otras condiciones | 33.55 min |
| Diferencia relativa de duración | +20.56% |
| Valor p de la prueba t | 1.33 × 10⁻¹¹ |

Los resultados identifican zonas de alta demanda y competidores con mayor volumen de viajes. En la ruta estudiada, los viajes bajo condiciones adversas fueron más largos en promedio. El análisis puede orientar decisiones de cobertura y planificación de tiempos de viaje, sin establecer causalidad.

**Nota metodológica:** para la versión de portafolio se conservaron las 197 filas coincidentes porque los horarios están redondeados y no se dispone de identificadores únicos de viaje. Se excluyeron seis registros de duración cero. La conclusión estadística del análisis original se mantiene. La independencia de los viajes no puede verificarse con estos datos.

### Dashboard interactivo en Power BI

Se desarrolló un dashboard interactivo para visualizar los principales resultados del análisis y facilitar la exploración de datos.

- Transformación y limpieza de datos mediante Power Query.
- Creación de ocho medidas DAX y seis indicadores KPI.
- Análisis de competidores y zonas de mayor demanda.
- Comparación de la duración promedio de los viajes según las condiciones meteorológicas y la hora del día.
- Filtro dinámico por intervalo horario, tooltips e interacciones personalizadas entre visualizaciones.
- Validación de indicadores ante diferentes contextos de filtrado.
- Diseño visual personalizado.

![Chicago Taxi Dashboard](Chicago_Taxi_Dashboard.png)

[Descargar dashboard de Power BI (.pbix)](Chicago_Taxi_Dashboard.pbix)

### Archivos y ejecución

- `chicago_taxi_analysis.ipynb`: notebook de análisis (en español), con resultados y gráficas.
- `sql_queries.sql`: seis consultas originales en PostgreSQL.
- `weather_scraping.py`: extracción de datos meteorológicos desde la fuente HTML.
- `data/`: tres archivos CSV suministrados para el ejercicio, sin modificaciones de contenido.
- `requirements.txt`: dependencias de Python.

Abre una terminal en la carpeta raíz del proyecto:

```bash
pip install -r requirements.txt
jupyter notebook chicago_taxi_analysis.ipynb
```

Ejecuta todas las celdas del notebook. Para ejecutar el scraping de forma independiente (requiere internet): `python weather_scraping.py`. Las consultas SQL requieren acceso a la base de datos relacional original; los CSV incluidos permiten reproducir el análisis de Python sin dicha conexión.

## English

Academic data analysis project exploring the Chicago taxi market in November 2017. Its goal is to identify demand patterns, evaluate competitor performance, and examine the relationship between weather conditions and trip duration for Zuber, a fictional ride-sharing company.

### Methodology

- **Extraction:** weather data scraping using Requests and BeautifulSoup; six SQL queries across trip, vehicle, neighborhood, and weather tables.
- **Preparation and analysis:** cleaning the supplied CSV results, exploratory analysis with pandas, and visualizations of demand by company and destination neighborhood.
- **Statistical validation:** Levene's test and a two-sided independent-samples t-test comparing average Saturday trip duration from Loop to O'Hare by weather conditions at departure.

### Results

| Metric | Result |
|---|---:|
| Flash Cab trips (November 15–16) | 19,558 |
| Taxi Affiliation Services trips (same period) | 11,422 |
| Average trips ending in Loop | 10,727.47 |
| Average trips ending in River North | 9,523.67 |
| Average duration in rainy or stormy conditions | 40.45 min |
| Average duration in other conditions | 33.55 min |
| Relative duration difference | +20.56% |
| t-test p-value | 1.33 × 10⁻¹¹ |

The analysis identifies high-demand areas and competitors with the largest trip volumes. Trips under adverse weather conditions were longer on average along the studied route. These findings can inform coverage and travel-time planning, without establishing causality.

**Methodological note:** the portfolio revision retains 197 matching rows because timestamps are rounded and unique trip identifiers are unavailable. Six zero-duration records were excluded. The original statistical conclusion remains unchanged. Trip independence cannot be verified with these data.

### Interactive Power BI Dashboard

An interactive dashboard was developed to visualize the main analytical findings and facilitate data exploration.

- Data transformation and cleaning using Power Query.
- Development of eight DAX measures and six KPIs.
- Competitor and high-demand neighborhood analysis.
- Comparison of average trip duration by weather conditions and hour of day.
- Dynamic hourly range slicer, tooltips, and customized visual interactions.
- KPI validation across different filter contexts.
- Custom dashboard design.

![Chicago Taxi Dashboard](Chicago_Taxi_Dashboard.png)

[Download Power BI dashboard (.pbix)](Chicago_Taxi_Dashboard.pbix)

### Files and setup

- `chicago_taxi_analysis.ipynb`: analysis notebook (in Spanish), including results and charts.
- `sql_queries.sql`: six original PostgreSQL queries.
- `weather_scraping.py`: weather data extraction from the source HTML page.
- `data/`: three CSV files supplied for the exercise, with unchanged contents.
- `requirements.txt`: Python dependencies.

From the project root, run:

```bash
pip install -r requirements.txt
jupyter notebook chicago_taxi_analysis.ipynb
```

Run all notebook cells. To run the scraper independently (internet access required): `python weather_scraping.py`. SQL execution requires the original relational database; the included CSVs allow the Python analysis to be reproduced without that connection.

### Data sources / Fuentes de datos

- [Taxi company trip counts](https://practicum-content.s3.us-west-1.amazonaws.com/learning-materials/data-analyst-eng/moved_project_sql_result_01.csv)
- [Destination neighborhood averages](https://practicum-content.s3.us-west-1.amazonaws.com/learning-materials/data-analyst-eng/moved_project_sql_result_04.csv)
- [Loop–O'Hare trips and weather](https://practicum-content.s3.us-west-1.amazonaws.com/learning-materials/data-analyst-eng/moved_project_sql_result_07.csv)
- [Historical weather HTML table](https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html)

### Autor / Author

Ángel Luis Ayala Guzmán · Data Analytics & Business Intelligence Portfolio

🌐 [Portfolio](https://angel-ayala-portfolio.my.canva.site/) · [LinkedIn](https://www.linkedin.com/in/angel-luis-ayala) · [angelluisayala21@gmail.com](mailto:angelluisayala21@gmail.com)
