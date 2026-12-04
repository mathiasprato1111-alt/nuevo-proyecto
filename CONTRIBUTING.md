# Guía de contribución

¡Gracias por tu interés en contribuir a **La Antorcha del Acantilado**!

## Cómo empezar

1. Haz un *fork* del repositorio y crea una rama desde `main`:
   ```bash
   git checkout -b feat/mi-mejora
   ```
2. Abre `godot_project/project.godot` con **Godot Engine 4.2+**.
3. Ejecuta la escena principal (`res://scenes/main.tscn`) con **F5** para comprobar que todo funciona.

## Convenciones de código (GDScript)

- Usa **tipado estático** siempre que sea posible (`var speed: float = 260.0`, `func respawn_at(pos: Vector2) -> void:`).
- Nombres de clases en `PascalCase` (`class_name UnstablePlatform`), variables y funciones en `snake_case`.
- Usa `tabs` para la indentación (estándar de Godot).
- Mantén los comentarios breves y enfocados en el *por qué* de la lógica.

## Pruebas antes de enviar un PR

Si tienes Godot en tu PATH, puedes ejecutar la validación rápida en modo *headless*:

```bash
cd godot_project
godot --headless --quit
godot --headless -s tests/test_mechanics.gd
```

## Licencia

Al contribuir, aceptas que tus aportaciones se distribuyan bajo la misma licencia **GNU GPLv3** del proyecto.
