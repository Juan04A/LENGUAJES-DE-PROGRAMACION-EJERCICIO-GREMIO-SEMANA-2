# Gremio Lógico – Fundamentos del paradigma lógico en Prolog
Materia: Lenguajes de Programación | Periodo: 2026-2 | Estado: Completado

Base de conocimiento en **Prolog** que modela un gremio de aventureros: personajes, misiones, inventarios y objetos requeridos. Se desarrolló en tres clases (una rama y un commit por clase). Empieza con hechos y consultas simples, sigue con reglas aritméticas y recursivas, y termina con un reporte narrativo que combina todo lo anterior.

## Capturas / Demo
![Vista principal](docs/screenshots/main.png)

| Clase 1 – Hechos y consultas | Clase 2 – Reglas y aritmética | Clase 3 – Listas y condicionales |
|---|---|---|
| ![Clase 1](docs/screenshots/clase1-consultas.png) | ![Clase 2](docs/screenshots/clase2-reglas.png) | ![Clase 3](docs/screenshots/clase3-listas.png) |

## Funcionalidad
- [x] **Clase 1 (08/09/2026):** hechos de personajes, misiones, inventarios y objetos requeridos; personaje propio con un arma como término compuesto; archivo de práctica `prueba.pl` [Commit](https://github.com/Juan04A/LENGUAJES-DE-PROGRAMACION-EJERCICIO-GREMIO-SEMANA-2/commit/e2cf13d0c70441c1f19c7a7a16a22e62babb5ec1)
- [x] **Clase 2 (10/09/2026):** reglas aritméticas (`xp_para_subir`, `vida_restante`), reglas recursivas (`xp_acumulada`, `dano_acumulado`) y comparaciones entre personajes (`mismo_nivel`, `es_balanceado`, `mas_fuerte`, `mismo_objeto`) [Commit](https://github.com/Juan04A/LENGUAJES-DE-PROGRAMACION-EJERCICIO-GREMIO-SEMANA-2/commit/29a9ab5c286ef1391f9459a277f814448bc84dea)
- [x] **Clase 3 (15/09/2026):** condicional `->` / `;` (`conjugar_accion`), validación de misiones (`puede_aceptar`, `tiene_requerido`), unión de inventarios con `append/3` (`fusionar_equipo`) y reporte narrativo con `atomic_list_concat/3` (`generar_reporte`) [Commit](https://github.com/Juan04A/LENGUAJES-DE-PROGRAMACION-EJERCICIO-GREMIO-SEMANA-2/commit/24fd72146bc5b7865e137731e4403aa1ee787bc0)

## Tecnologías
`Prolog` | `SWI-Prolog` | `Visual Studio Code`

## Ejecución
Requisito: tener [SWI-Prolog](https://www.swi-prolog.org/download/stable) instalado. También funciona en línea en [SWISH](https://swish.swi-prolog.org).

```bash
# Instrucciones paso a paso
git clone https://github.com/Juan04A/LENGUAJES-DE-PROGRAMACION-EJERCICIO-GREMIO-SEMANA-2.git
cd LENGUAJES-DE-PROGRAMACION-EJERCICIO-GREMIO-SEMANA-2
swipl gremio.pl
```

Consultas de ejemplo (escríbelas después de `?-`; presiona `;` para ver más resultados):

```prolog
% Clase 1 – hechos
?- personaje('Rin', Nivel, Vida).
?- tiene('Juanito', arma(Nombre, Danio, _)).

% Clase 2 – aritmética y recursión
?- xp_acumulada(3, X).                 % X = 180
?- mas_fuerte('Juanito', 'Kael').      % true

% Clase 3 – listas y reporte
?- fusionar_equipo('Kael', 'Rin', Equipo).
?- generar_reporte('Juanito', m1, Mensaje).
% Mensaje = 'Juanito es capaz de completar Bosque de Sombras por 50 XP'

% Ver paso a paso cómo Prolog resuelve una consulta
?- trace, generar_reporte('Juanito', m1, Mensaje).
```

## Métricas de Progreso
| Indicador | Valor |
|---|---|
| Commits totales | 5 |
| Issues/PRs fusionados | 1/1 |
| Ramas de trabajo | 3 (`main`, `COMMIT-2-10/09/2026`, `COMMIT-3-15/09/2026`) |
| Cobertura de pruebas | N/A (consultas interactivas documentadas en las capturas) |
| Última actualización | 2026-12-13 |

## Reflexión y Aprendizajes
- **Habilidades desarrolladas:** modelar un problema con hechos y reglas, hacer cálculos con `is`, escribir reglas recursivas con caso base, manejar listas con `member/2` y `append/3`, usar el condicional `->` / `;`, armar textos con `atomic_list_concat/3` y depurar con `trace`.
- **Qué funcionó bien:**
  - Construir el gremio por capas, una clase por rama, hizo que cada regla nueva reutilizara las anteriores. `generar_reporte` llama a `puede_aceptar` y a `conjugar_accion` sin repetir su lógica.
  - `trace` mostró paso a paso cómo Prolog unifica y retrocede para resolver una consulta.
- **Qué se podría mejorar:**
  - `generar_reporte` solo valida el nivel y no los objetos requeridos. Por eso dice que Juanito puede completar la Torre Arcana aunque no tiene `grimorio`. Hay que añadir una condición como `forall(requiere(MisionID, O), tiene_requerido(Personaje, O))`.
  - `mismo_nivel` devuelve cada pareja dos veces (`Rin-Juanito` y `Juanito-Rin`). Con `P1 @< P2` en lugar de `P1 \== P2` saldría una sola vez.
  - Al cargar el archivo, SWI-Prolog avisa que las cláusulas de `personaje/3` e `inventario/2` no están juntas, porque el personaje propio está al final del archivo. Hay que agruparlas o declarar `:- discontiguous`.
  - Las ramas de la clase 2 y la clase 3 salieron las dos desde el commit 1, en lugar de salir una de la otra. Por eso `main` se quedó en la clase 1 hasta que se fusionó la rama de la clase 3 con un pull request.
- **Conceptos clave aplicados de la materia:**
  - **Paradigma declarativo:** se describe *qué* es verdad (hechos y reglas) y el motor de Prolog busca las soluciones por unificación y backtracking.
  - **Recursión:** `xp_acumulada(0,0)` es el caso base y cada llamada reduce `N` hasta llegar a él, igual que la inducción matemática.
  - **`=`, `is` y `=:=`:** `=` unifica términos, `is` evalúa una expresión aritmética y `=:=` compara dos valores numéricos.
  - **Átomos vs. variables:** lo que empieza con mayúscula es una variable. Por eso `'Elara'` va entre comillas simples.
