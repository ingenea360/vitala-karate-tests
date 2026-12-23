# Vitala — Automatización de Congelación de Membresías (Karate DSL)

Suite de pruebas automatizadas de API para las reglas de negocio del microservicio de congelación de membresías de Vitala, construida con **Karate DSL** y un **Karate MockServer** local.

## Escenarios automatizados
- **CP-04 (Crítico):** Aprobación de una congelación normal en el tope exacto de 60 días (asociado al Hallazgo A).
- **CP-09 (Alto):** Rechazo de solicitud de congelación directo contra el servicio cuando la membresía está inactiva o tiene pagos pendientes.

## Cómo funciona el proyecto
El proyecto no requiere levantar servicios externos ni bases de datos:
- `src/test/java/vitala/CongelacionesRunnerTest.java`: inicia automáticamente el `MockServer` en un puerto libre antes de las pruebas, ejecuta los escenarios y apaga el servidor al terminar.
- `src/test/resources/mock/vitala-mock.feature`: simula el endpoint `POST /congelaciones` aplicando las reglas de negocio.
- `src/test/resources/karate-config.js`: configura la URL base (`baseUrl`) que usan las pruebas.
- `src/test/resources/features/congelaciones.feature`: contiene los escenarios en Gherkin (`CP-04` y `CP-09`) y sus validaciones de estado HTTP y respuesta JSON.

## Requisitos previos
- **Java 17 o 21** (recomendado JDK 17 o JDK 21)
- **Maven 3.8+**

## Cómo inicializar y ejecutar las pruebas

### Opción 1: Desde consola (recomendada)
```bash
git clone [https://github.com/ingenea360/vitala-karate-tests.git](https://github.com/ingenea360/vitala-karate-tests.git)
cd vitala-karate-tests
mvn clean test
```

### Opción 2: Desde IntelliJ IDEA
1. Abrir la carpeta del proyecto `vitala-karate-tests` como proyecto Maven.
2. Verificar que el Project SDK sea **Java 17 o Java 21**.
3. Abrir `src/test/java/vitala/CongelacionesRunnerTest.java` y presionar el botón verde **Run** en `testCongelaciones()`.

## Reporte de resultados
Al finalizar la ejecución, Karate genera automáticamente el reporte HTML en:
`target/karate-reports/karate-summary.html`

Para verlo, abre ese archivo en cualquier navegador.