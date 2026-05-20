<!--
SPDX-License-Identifier: MIT
Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
Licensed under the MIT License. See the LICENSE file at the repository root.
-->

# Shader Hot Reload — Benchmark Scenarios

Шейдерные сценарии-фикстуры для бенчмарка стратегий минимальной инвалидации
графических конвейеров (Vulkan PSO).

Shader fixture scenarios for benchmarking minimal graphics-pipeline (Vulkan PSO)
invalidation strategies.

**[Русский](#русский) · [English](#english)**

---

## Русский

### Зачем этот репозиторий

Каждый каталог здесь — самостоятельное дерево GLSL-шейдеров
(`.vert` / `.frag` / `.glsl`) со специально сконструированной, заранее
известной структурой `#include`. Это **тестовые данные** магистерской
диссертации **«Горячая перезагрузка шейдеров GLSL»** (*Hot reloading of GLSL
shaders*) — НИУ ВШЭ, факультет компьютерных наук, образовательная программа
«Системное программирование».

Диссертация описывает автономную систему *dependency-aware hot reload*
шейдеров для Vulkan: при изменении файла система по обратному графу
`#include`-зависимостей вычисляет и пересоздаёт **только затронутые**
графические конвейеры (PSO), а не пересобирает их все. Код самой системы
(FileWatcher, ShaderCompiler, DependencyGraph, PipelineRegistry и др.) живёт в
основном репозитории проекта — **здесь находятся только сами сценарии**.

### Как я их использовал в работе

В главе «Экспериментальная оценка» на этих сценариях измеряются и сравниваются
три стратегии инвалидации:

- **Naive** — пересоздаёт все конвейеры при любом изменении файла;
- **Hash-based** — перечитывает include-конус каждого корня с диска;
- **DAG + BFS** — обратный BFS по графу зависимостей, минимальное подмножество.

Для каждого сценария фиксируется правка одного файла, после чего сравнивается
число затронутых корней-конвейеров (`affected`) и модельное время
`sim_total_ms`. Сценарии подобраны так, чтобы покрыть разные формы графа
зависимостей — от плоского корня без `#include` до крупной многослойной
библиотеки — и показать, где и насколько `DAG + BFS` обгоняет наивную
пересборку (на `aurora_engine` отрыв достигает ×258).

### Сценарии

| Каталог | Что моделирует | Корней `R` |
|---|---|---:|
| `flat_root` | один корень без `#include` — базовая стоимость вызова | 2 |
| `fan_out` | один корень с N соседними `#include` — ширина на глубине 1 | 2 |
| `diamond` | корень композитит N эффектов, все включают общий `common.glsl` (его и правят) | 2 |
| `deep_chain` | линейная цепочка `a0 → a1 → … → aD` — масштабирование по глубине | 2 |
| `wide_tree` | ветвящееся дерево из 4 уровней — смешанная форма | 2 |
| `realistic` | снимок реального дерева шейдеров проекта | 2 |
| `many_roots_isolated` | 500 независимых корней, у каждого приватный `#include`; правится один лист | 501 |
| `aurora_engine` | крупная библиотека (~80 модулей: PBR, IBL, атмосфера, SDF, объёмы, постобработка), hero-шейдер + 256 материалов-перестановок | 258 |
| `no_op_edit` | сохранение общего хедера **без изменения байт** (двигается только `mtime`) | 4 |

Каталог `aurora_planets` — отдельная демосцена для визуальной проверки
multi-PSO; в численное сравнение не входит.

### Как выглядят сценарии

**`aurora_engine`** — самый тяжёлый сценарий: крупная шейдерная библиотека, из
которой собирается один hero-кадр и сотни материалов-перестановок.

![Hero-кадр aurora_engine](images/aurora_engine_render.png)

> Hero-кадр демосцены `aurora_engine`: процедурная планета (раймарчинг +
> FBM-шум), кольца (SDF-примитивы), атмосферное рассеяние, звёздное поле и
> постобработка — каждый эффект является отдельным модулем библиотеки.

![Граф зависимостей aurora_engine](images/aurora_engine_dag.png)

> Граф `#include`-зависимостей `aurora_engine`: корни демо слева, центральный
> слой PBR/IBL/атмосферы посередине, листовые модули процедурных шумов справа.
> Правка любого листа транзитивно затрагивает десятки родителей, но реально
> аффектированный корень — ровно один из 258.

**`aurora_planets`** — демосцена из четырёх независимых конвейеров (сетка 2×2):
на ней наглядно видно, что правка одного `#include`-файла перерисовывает только
зависящие от него планеты.

![aurora_planets, 4 PSO](images/aurora_planets_grid.png)

> `aurora_planets`: четыре независимых PSO в сетке 2×2.

Минимальная инвалидация в действии — одна правка задевает ровно тех, кто от
неё зависит:

| Правка `#include`-файла | Затронуто слотов | Результат |
|---|:--:|---|
| `planets/p2/sdf.glsl` (приватный SDF одной планеты) | 1 | ![Сценарий A](images/scenario_a.png) |
| `pair_a/style.glsl` (общий стиль верхней пары) | 2 | ![Сценарий B](images/scenario_b.png) |
| `common/camera.glsl` (общая камера сцены) | 4 | ![Сценарий C](images/scenario_c.png) |

### Авторство и лицензия

Все шейдеры и сценарии в этом репозитории написаны **mlesayan
(`qwert11223381@gmail.com`)** в рамках указанной магистерской диссертации.
Копирайт-заголовок проставлен в каждом исходном файле; репозиторий
распространяется по лицензии **MIT** — см. файл [`LICENSE`](LICENSE).

---

## English

### What this repository is

Each directory here is a self-contained tree of GLSL shaders
(`.vert` / `.frag` / `.glsl`) with a deliberately constructed, known
`#include` structure. These are the **benchmark fixtures** for the master's
thesis **"Hot reloading of GLSL shaders"** — HSE University, Faculty of
Computer Science, "System Programming" programme.

The thesis presents a standalone *dependency-aware hot reload* system for
Vulkan: when a file changes, the system walks the reverse `#include`
dependency graph and recreates **only the affected** graphics pipelines
(PSOs) instead of rebuilding all of them. The system's own code
(FileWatcher, ShaderCompiler, DependencyGraph, PipelineRegistry, etc.) lives
in the main project repository — **this repository holds only the scenarios**.

### How they were used in the thesis

In the experimental-evaluation chapter, these scenarios drive a comparison of
three invalidation strategies:

- **Naive** — recreates every pipeline on any file change;
- **Hash-based** — re-reads each root's include cone from disk;
- **DAG + BFS** — reverse BFS over the dependency graph, minimal subset.

For each scenario a single file edit is applied, then the number of affected
pipeline roots (`affected`) and the modelled `sim_total_ms` are compared. The
scenarios are chosen to cover different dependency-graph shapes — from a flat
root with no `#include` to a large layered library — and to show where and by
how much `DAG + BFS` beats the naive rebuild (up to ×258 on `aurora_engine`).

### Scenarios

| Directory | What it models | Roots `R` |
|---|---|---:|
| `flat_root` | one root, no `#include` — baseline call cost | 2 |
| `fan_out` | one root with N sibling `#include`s — width at depth 1 | 2 |
| `diamond` | root composites N effects sharing a common `common.glsl` (the edited file) | 2 |
| `deep_chain` | linear chain `a0 → a1 → … → aD` — scaling by depth | 2 |
| `wide_tree` | branching 4-level tree — mixed shape | 2 |
| `realistic` | snapshot of the project's real shader tree | 2 |
| `many_roots_isolated` | 500 independent roots, each with a private `#include`; one leaf edited | 501 |
| `aurora_engine` | large library (~80 modules: PBR, IBL, atmosphere, SDF, volumetrics, post), a hero shader + 256 material permutations | 258 |
| `no_op_edit` | saving a shared header **without changing any bytes** (only `mtime` moves) | 4 |

The `aurora_planets` directory is a separate demo scene for visual multi-PSO
verification; it is not part of the numerical comparison.

### What the scenarios look like

**`aurora_engine`** — the heaviest scenario: a large shader library from which
one hero frame and hundreds of material permutations are assembled.

![aurora_engine hero frame](images/aurora_engine_render.png)

> Hero frame of the `aurora_engine` demo: a procedural planet (raymarching +
> FBM noise), rings (SDF primitives), atmospheric scattering, a starfield and
> post-processing — each effect is a separate module of the library.

![aurora_engine dependency graph](images/aurora_engine_dag.png)

> The `#include` dependency graph of `aurora_engine`: demo roots on the left,
> the central PBR/IBL/atmosphere layer in the middle, procedural-noise leaf
> modules on the right. Editing any leaf transitively touches dozens of
> parents, yet exactly one root out of 258 is actually affected.

**`aurora_planets`** — a demo scene of four independent pipelines (a 2×2 grid)
that visually shows a single `#include` edit repainting only the planets that
depend on it.

![aurora_planets, 4 PSOs](images/aurora_planets_grid.png)

> `aurora_planets`: four independent PSOs in a 2×2 grid.

Minimal invalidation in action — one edit touches exactly its dependents:

| Edited `#include` file | Slots affected | Result |
|---|:--:|---|
| `planets/p2/sdf.glsl` (one planet's private SDF) | 1 | ![Scenario A](images/scenario_a.png) |
| `pair_a/style.glsl` (shared style of the top pair) | 2 | ![Scenario B](images/scenario_b.png) |
| `common/camera.glsl` (the scene's shared camera) | 4 | ![Scenario C](images/scenario_c.png) |

### Authorship and license

All shaders and scenarios in this repository were written by **mlesayan
(`qwert11223381@gmail.com`)** as part of the master's thesis above. A copyright
header is present in every source file; the repository is distributed under the
**MIT License** — see the [`LICENSE`](LICENSE) file.
