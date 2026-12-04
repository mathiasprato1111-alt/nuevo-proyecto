# La Antorcha del Acantilado

![Banner de La Antorcha del Acantilado](docs/banner.jpeg)

<div align="center">

![Godot Engine](https://img.shields.io/badge/Godot-4.x-478CBF?style=for-the-badge&logo=godot-engine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-2.0-355570?style=for-the-badge&logo=godot-engine&logoColor=white)
![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg?style=for-the-badge)
![Genre](https://img.shields.io/badge/G%C3%A9nero-Plataformas%202D-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Estado-Prototipo%20Jugable%20(1%20Nivel)-success?style=for-the-badge)

</div>

---

Un pueblo costero partido en dos por un desfiladero interminable: los puentes colgantes cedieron y la niebla baja cada noche hasta casi borrar el suelo. **Valeria**, una mensajera entrenada para cruzar cornisas y vigas rotas, debe avanzar de saliente en saliente llevando una antorcha de señal hasta la torre de vigía antes de que la bruma cubra el último paso seguro.

---

## Cómo se une la premisa con las mecánicas de plataformas

- **Saltos entre alturas y bordes rotos:** Cada tramo obliga a medir impulsos, caer en plataformas inestables que ceden tras pisarlas y encadenar saltos para no perder altura ni caer al vacío.
- **La niebla como peligro vertical:** Si bajas demasiado o tardas en cruzar un sector, la niebla ascendente oculta el borde del siguiente saliente, reduce la visibilidad y vuelve más difícil calcular el aterrizaje. Si te envuelve por completo, pierdes la ruta y vuelves al último punto de control.
- **Señales de luz y ruta:** Encender faroles y braseros en puntos altos sirve como punto de control visual (*checkpoint*), disipa brevemente la bruma cercana y marca el camino seguro hacia arriba.

---

## Conflicto central

La torre de vigía dejó de emitir su haz hace tres noches y los habitantes quedaron aislados en distintos niveles del acantilado. Valeria no solo tiene que llegar arriba con vida: debe descubrir quién apagó la señal y qué se esconde debajo de la capa de niebla.

---

## Controles (Prototipo de 1 Nivel)

| Acción | Teclas |
| :--- | :--- |
| Moverse a izquierda / derecha | `A` / `D` o `Flecha Izquierda` / `Flecha Derecha` |
| Saltar | `Espacio`, `W` o `Flecha Arriba` |
| Pausar / Continuar | `Esc` |
| Reiniciar desde el último brasero | `R` |

---

## Estructura del proyecto

```text
nuevo-proyecto/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md
│   │   ├── feature_request.md
│   │   └── config.yml
│   ├── workflows/
│   │   └── ci.yml
│   └── PULL_REQUEST_TEMPLATE.md
├── docs/
│   └── banner.jpg                 # Banner oficial en estética oscura fúnebre
├── godot_project/
│   ├── project.godot
│   ├── icon.svg                   # Icono vectorial monocromático
│   ├── scenes/
│   │   ├── main.tscn              # Nivel único: ascenso por el desfiladero
│   │   ├── player.tscn            # Valeria con su antorcha y partículas
│   │   ├── brazier.tscn           # Farol / brasero (checkpoint visual)
│   │   ├── unstable_platform.tscn # Viga rota / plataforma inestable
│   │   └── watchtower.tscn        # Torre de vigía (meta del nivel)
│   ├── scripts/
│   │   ├── player.gd
│   │   ├── rising_fog.gd
│   │   ├── brazier.gd
│   │   ├── unstable_platform.gd
│   │   ├── watchtower.gd
│   │   ├── sfx_manager.gd         # Efectos de sonido procedurales
│   │   └── level_manager.gd
│   └── tests/
│       └── test_mechanics.gd      # Pruebas headless en Godot
├── .gitattributes
├── .gitignore
├── CHANGELOG.md
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE                        # GNU General Public License v3.0 (Copyleft)
└── README.md
```

---

## Cómo ejecutar el minijuego en Godot

1. Descarga e instala **Godot Engine 4.2+** (recomendado 4.3 o superior).
2. Abre el gestor de proyectos de Godot y haz clic en **Importar** (`Import`).
3. Selecciona el archivo `godot_project/project.godot`.
4. Pulsa **F5** (o el botón *Play*) para iniciar el nivel único.

---

## Licencia

Este proyecto se distribuye bajo la licencia **GNU General Public License v3.0 (GPLv3)**, una licencia *copyleft* fuerte que garantiza que cualquier obra derivada o modificación distribuida mantenga las mismas libertades y términos de licencia. Consulta el archivo [LICENSE](LICENSE) para más detalles.
