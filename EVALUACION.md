# Informe de evaluación — Plantilla

Rellena este informe con los hallazgos de tu ejecución de la prueba.

## Resumen ejecutivo

### Calificación Global:**(100% Tests pasados)**

**Métricas Generales:**

* **Tests totales ejecutados:** 5
* **Tests pasados:** 5 (100%)
* **Tests fallados:** 0 (0%)
* **Tiempo total de ejecución:** <100 ms
* **Cobertura de funciones:** 100% (todas las funciones públicas probadas)

**Resumen Ejecutivo de Stress Testing**
Se ejecutaron pruebas de carga con diferentes niveles de concurrencia para evaluar el comportamiento del sistema bajo presión. El componente C++ demostró excelente estabilidad con 0% de tasa de error en todos los escenarios.

\*\*Resumen Ejecutivo de Stress Testing\*\*
Se ejecutaron pruebas de carga con diferentes niveles de concurrencia para evaluar el comportamiento del sistema bajo presión. El componente C++ demostró excelente estabilidad con 0% de tasa de error en todos los escenarios.

\\\*\\\*Resumen Ejecutivo de Stress Testing\\\*\\\*
Se ejecutaron pruebas de carga con diferentes niveles de concurrencia para evaluar el comportamiento del sistema bajo presión. El componente C++ demostró excelente estabilidad con 0% de tasa de error en todos los escenarios.

\\\\\\\*\\\\\\\*Resumen Ejecutivo de Stress Testing\\\\\\\*\\\\\\\*
Se ejecutaron pruebas de carga con diferentes niveles de concurrencia para evaluar el comportamiento del sistema bajo presión. El componente C++ demostró excelente estabilidad con 0% de tasa de error en todos los escenarios.
| Nivel | Threads | Iteraciones | Total Ops | Success Rate | Throughput | P50 | P90 | P99 | Duración |
|-------|---------|-------------|-----------|--------------|------------|-----|-----|-----|----------|
| \\\\\\\*\\\\\\\*Ligero\\\\\\\*\\\\\\\* | 10 | 50 | 500 | 100% | 41.67 ops/s | 143ms | 201ms | 260ms | 12s |
| \\\\\\\*\\\\\\\*Medio\\\\\\\*\\\\\\\* | 50 | 100 | 5,000 | 100% | 46.30 ops/s | 637ms | 1169ms | 1655ms | 108s |



**Estado de componentes:**

* **C++ (biometrics):** 3/3 tests PASS - Operativo al 100%
* **Java (BiometricsClient):** 2/2 tests PASS - Operativo al 100%

## Pruebas ejecutadas

1. Tests Funcionales C++ (Google Test 1.14.0)
   Suite ejecutada: bio\_tests.exe
   Timestamp: 2025-11-15 22:54:26
   Resultado global: 3/3 PASS (100%)

Tests Funcionales C++ (Google Test 1.14.0)
Suite ejecutada: bio\\\_tests.exe
Timestamp: 2025-11-15 22:54:26
Resultado global: 3/3 PASS (100%)

Tests Funcionales C++ (Google Test 1.14.0)
   Suite ejecutada: bio\\\\\\\_tests.exe
   Timestamp: 2025-11-15 22:54:26
   Resultado global: 3/3 PASS (100%)
   | # | Test Suite | Test Case | Función Probada | Resultado | Tiempo | Archivo |
   |---|-----------|-----------|-----------------|-----------|--------|---------|
   | 1 | EnrollTest | HandlesValidImage | `enroll()` | PASS | 0 ms | bio\\\\\\\_tests.cpp:4 |
   | 2 | ExtractTest | FeatureLength | `extract\\\\\\\_features()` | PASS | 0 ms | bio\\\\\\\_tests.cpp:12 |
   | 3 | CompareTest | SimilarityBounds | `compare()` | PASS | 0 ms | bio\\\\\\\_tests.cpp:18 |

2. Tests Funcionales Java (JUnit 5.9.3)
   Suite ejecutada: BiometricsClientTest
   Timestamp: 2025-11-15 22:54:54
   Resultado global:  2/2 PASS (100%)

Tests Funcionales Java (JUnit 5.9.3)
Suite ejecutada: BiometricsClientTest
Timestamp: 2025-11-15 22:54:54
Resultado global:  2/2 PASS (100%)

Tests Funcionales Java (JUnit 5.9.3)
   Suite ejecutada: BiometricsClientTest
   Timestamp: 2025-11-15 22:54:54
   Resultado global:  2/2 PASS (100%)
   | # | Test Case | Método Probado | Resultado | Tiempo | Línea |
   |---|-----------|----------------|-----------|--------|-------|
   | 1 | enrollReturnsId | `enroll(byte\\\\\\\[])` | ✅ PASS | 25 ms | BiometricsClientTest.java:9 |
   | 2 | enrollEmptyThrows | `enroll(byte\\\\\\\[])` | ✅ PASS | 2 ms | BiometricsClientTest.java:18 |

## Stress tests

Se han realizado varios stress tests con el binario de los tests para simular carga de código. Igualmente al tratarse de un código simple no se esperan grandes problemas.
Análisis Detallado por Nivel de Carga

1. Test Ligero (10 threads, 50 iteraciones)
   Configuración:
   ⦁	Timestamp: 20251115\_232156
   ⦁	Target: C++ (bio\_tests.exe)
   ⦁	Operación: EnrollTest.HandlesValidImage
   ⦁	Total de operaciones: 500
   Métricas de Latencia:
   **Métricas de Latencia:**

Test Ligero (10 threads, 50 iteraciones)
Configuración:
⦁	Timestamp: 20251115\\\_232156
⦁	Target: C++ (bio\\\_tests.exe)
⦁	Operación: EnrollTest.HandlesValidImage
⦁	Total de operaciones: 500
Métricas de Latencia:
\*\*Métricas de Latencia:\*\*

Test Ligero (10 threads, 50 iteraciones)
   Configuración:
   ⦁	Timestamp: 20251115\\\\\\\_232156
   ⦁	Target: C++ (bio\\\\\\\_tests.exe)
   ⦁	Operación: EnrollTest.HandlesValidImage
   ⦁	Total de operaciones: 500
   Métricas de Latencia:
   \\\*\\\*Métricas de Latencia:\\\*\\\*
   | Métrica | Valor |
   |---------|-------|
   | Mínima | 75 ms |
   | Media | 147.64 ms |
   | Máxima | 306 ms |
   | \\\*\\\*P50 (Mediana)\\\*\\\* | \\\*\\\*143 ms\\\*\\\* |
   | \\\*\\\*P90\\\*\\\* | \\\*\\\*201 ms\\\*\\\* |
   | \\\*\\\*P95\\\*\\\* | \\\*\\\*220 ms\\\*\\\* |
   | \\\*\\\*P99\\\*\\\* | \\\*\\\*260 ms\\\*\\\* |
   Métricas de Rendimiento:
   ⦁	Throughput: 41.67 ops/seg
   ⦁	Tasa de error: 0.00%
   ⦁	Operaciones exitosas: 500/500 (100%)
   ⦁	Duración total: 12 segundos
   Interpretación:
   ⦁	Latencia baja y predecible bajo carga ligera
   ⦁	Distribución de tiempos muy concentrada (95% < 220ms)

2. Test Medio (50 threads, 100 iteraciones)
   Configuración:
   ⦁	Timestamp: 20251115\_232310
   ⦁	Target: C++ (bio\_tests.exe)
   ⦁	Operación: EnrollTest.HandlesValidImage
   ⦁	Total de operaciones: 5,000
   Métricas de Latencia:
   **Métricas de Latencia:**

Test Medio (50 threads, 100 iteraciones)
Configuración:
⦁	Timestamp: 20251115\\\_232310
⦁	Target: C++ (bio\\\_tests.exe)
⦁	Operación: EnrollTest.HandlesValidImage
⦁	Total de operaciones: 5,000
Métricas de Latencia:
\*\*Métricas de Latencia:\*\*

Test Medio (50 threads, 100 iteraciones)
   Configuración:
   ⦁	Timestamp: 20251115\\\\\\\_232310
   ⦁	Target: C++ (bio\\\\\\\_tests.exe)
   ⦁	Operación: EnrollTest.HandlesValidImage
   ⦁	Total de operaciones: 5,000
   Métricas de Latencia:
   \\\*\\\*Métricas de Latencia:\\\*\\\*
   | Métrica | Valor |
   |---------|-------|
   | Mínima | 54 ms |
   | Media | 679.02 ms |
   | Máxima | 2,370 ms |
   | \\\*\\\*P50 (Mediana)\\\*\\\* | \\\*\\\*637 ms\\\*\\\* |
   | \\\*\\\*P90\\\*\\\* | \\\*\\\*1,169 ms\\\*\\\* |
   | \\\*\\\*P95\\\*\\\* | \\\*\\\*1,322 ms\\\*\\\* |
   | \\\*\\\*P99\\\*\\\* | \\\*\\\*1,655 ms\\\*\\\* |
   Métricas de Rendimiento:
   ⦁	Throughput: 46.30 ops/seg
   ⦁	Tasa de error: 0.00%
   ⦁ Operaciones exitosas: 5,000/5,000 (100%)
   ⦁	Duración total: 108 segundos
   Interpretación:
   ⦁	Latencia aumenta significativamente con concurrencia (x4.5 en P50, x6.4 en P99)
   ⦁	Throughput se mantiene estable (~46 ops/s)
   ⦁	P99 > 1 segundo indica contención por recursos
   ⦁	Sin fallos ni errores (100% success rate)
   ⦁	Sistema saturado CPU-bound: los threads compiten por tiempo de CPU
   Comparación Ligero vs Medio:

Métrica       | Ligero    | Medio      | Δ Incremento
--------------|-----------|------------|-------------
P50           | 143 ms    | 637 ms     | +345% 
P90           | 201 ms    | 1,169 ms   | +482% 
P99           | 260 ms    | 1,655 ms   | +537% 
Throughput    | 41.67/s   | 46.30/s    | +11% 



**Recomendaciones de Stress Testing**
Configurar límites de concurrencia en producción
⦁	Límite recomendado: 20-30 workers concurrentes
⦁	Razón: Mantener P99 < 500ms
⦁	Implementación: Pool de threads con tamaño fijo
Ejecutar stress tests en CI/CD
⦁	Frecuencia: Nightly builds
⦁	Threshold: P99 < 300ms en carga ligera, < 1000ms en carga media
⦁	Acción: Fallar build si se exceden límites
Añadir monitoreo de recursos
⦁	Métricas: CPU %, memoria RSS, context switches
⦁	Herramienta: Instrumentar con `perf`, `valgrind --tool=massif`. Ya que se comentaban en la oferta que ya son conocidas por el equipo.
⦁	Objetivo: Identificar bottlenecks específicos
Probar en hardware de producción
⦁	Razón: Resultados actuales son de mi portatil
⦁	Expectativa: Server multi-core debería alcanzar 500+ ops/s
⦁	Acción: Ejecutar benchmark en ambiente staging



## Hallazgos y recomendaciones

Se han identificado varios fallos triviales al tratarse de una prueba aislada de nivel con funciones dummy y escasos tests. Por motivos obvios se ha decidido ignorar, aunque en un entorno real sería necesario mayor rigurosidad de código y tests. Establecer una mayor rigurosidad de tests unitarios como MC/DC o decission voverage sería recomendable.

El código entregado no compilaba por falta de librerías. Por ejemplo aunque el uso de tipos estandarizados como uint8\_t es recomendado, sería necesaria añadir la librería correspondiente o declararlo. Tube que implementar estos pequeños arreglas para compilar el código y ejecutar los tests.



Se recomienda mejorar el script de regresión añadiendo BL para comprar los resultados. Por último los tests podrían automatizarse mediante GitHub actions o Jenkins para ser ejecutados y sus resultados sumarizados durante la noche. En caso de considerarse necesario, podría implementarse un sistema de alertas mediante correo con los resultados o únicamente en caso de fallos.



Los resultados podrían sumarizarse con reports y graficar para facilitar su lectura. Mi recomendación sería utilizar graphana y prometheus para ello.

