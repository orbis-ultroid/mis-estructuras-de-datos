# 📊 Reporte de Autograding

**Fecha:** 2026-03-20  
**Configuración:** `.github/classroom/autograding.json`  
**Entradas de autograding:** 5  
**Puntos máximos:** 200

## Resultados Detallados (ejecución local)

- ✅ **Ejercicio 1: Vector Fijo** — 30 pts — Resultado: 30/30
- ✅ **Ejercicio 2: Vector Dinámico** — 40 pts — Resultado: 40/40
- ✅ **Ejercicio 3: Lista Enlazada** — 40 pts — Resultado: 40/40
- ✅ **Ejercicio 4: Cola (Queue)** — 40 pts — Resultado: 40/40
- ✅ **Ejercicio 5: Estructuras SPL** — 50 pts — Resultado: 50/50

## Resumen Final

**Puntuación:** 200 / 200 puntos (100%)

### Evaluación

✅ **APROBADO — Todos los tests automáticos pasan localmente**

### Información Técnica

- **Comando de verificación (local):** `XDEBUG_MODE=off vendor/bin/phpunit --testdox`
- **Resultado PHPUnit local:** OK — 31 tests, 71 assertions
- **Archivos verificados:** tests/\*.php (VectorFijoTest, VectorDinamicoTest, ListaEnlazadaTest, ColaTest, SplDataStructuresTest)
- **Timeout por prueba (autograding):** 10s (configurado en `.github/classroom/autograding.json`)
- **Notas:**
  - El autograding en GitHub Classroom utilizará las entradas y puntos definidos en `.github/classroom/autograding.json` (total 200 pts).
  - Para ejecución de ejemplos manuales desde la interfaz web usar `composer serve` y la tarjeta "Ejecutar Tests de Ejercicios" en `index.php`.

---

Si quieres, puedo:

- Generar un CSV con los nombres de tests y puntos para importación en otra plataforma.
- Ajustar la distribución de puntos por ejercicios o dividir ejercicios en sub-tests para puntos más finos.
