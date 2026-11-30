# shiva_loading

A small legacy Shiva3D / Stacked engine project that implements a splash-screen loader. At startup it displays a branded HUD, reads the target package URI and configuration URI from the engine's startup environment variables, waits until the package reports a ready installation status, and then launches the target application.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of this project may have been edited, anonymized or removed.

## Requirements / How to run

- Shiva3D / Stacked editor and runtime (legacy toolchain); no modern package manager is needed.
- Embedded Lua scripting: `.lua` sources and their compiled `.lub` / `.luo` counterparts.
- Originally targeted at Windows; the embedded image metadata records Adobe Photoshop CS5 on Windows.
- Optional: a target package and configuration exposed through `S3DStartUpOptions.PackURI` and `S3DStartUpOptions.ConfigURI`.

1. Copy this folder into a Shiva3D workspace.
2. Open `Project.cfg` and the startup stack `S3DStartup.stk` with the Shiva3D editor.
3. Provide the two startup environment variables pointing to the package and configuration to launch.
4. Run `S3DStartup.stk`: the `splash` HUD shows the logo, `MainAI` moves from the `loading` state to `ready`, and `system.launch(uri, curi)` starts the target.

## Structure

- `S3DStartup.stk`, `S3DStartup.xml`, `S3DStartup.xsl`: compiled startup resource pack and its export report / stylesheet.
- `Project.cfg`: editor state and recent resource identifiers.
- `Games/loading.gam`, `Resources/AIModels/MainAI.aim`, `Resources/HUD/splash.hud`: game, AI model and HUD definitions.
- `Resources/Scripts/`: Lua handlers and states, with compiled `.lub` / `.luo` versions and legacy `.bak` sources.
- `Resources/Textures/`, `Resources/Fonts/`: runtime textures (`.tga`, `.dds`) and font data.
- `Material/`: original image sources (`.jpg`, `.psd`) used for the splash and logo.
- `Models/`: default light-set models and thumbnails.
- `Scenes/`: empty scene container.

## Disclaimer

This software is provided "as is", without warranty of any kind. No liability is accepted for errors, data loss or damages that may result from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC BY-NC-4.0 (see the `LICENSE` file).

## Assets and external references

No external asset download is required. Every texture, font and script needed by the loader is included in the repository, and no large file exceeds 100 MB, so no Release ZIP is provided. The only external strings present are standard Adobe/W3C metadata namespaces inside image XMP data and the public W3C namespace in the XSL stylesheet; they are not project dependencies.

## License

Licensed under Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC-4.0). See `LICENSE` for the full legal text.

---

# shiva_loading

Proyecto heredado de Shiva3D / Stacked que implementa una pantalla de carga. Al inicio muestra una HUD con el logotipo, lee la URI del paquete de destino y la URI de configuración de las variables de entorno de arranque del motor, espera a que el paquete informe de una instalación lista y, a continuación, lanza la aplicación destino.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes del proyecto se encuentren editadas, anonimizadas o eliminadas.

## Requisitos / Cómo ejecutar

- Editor y motor Shiva3D / Stacked (herramienta heredada); no se necesita un gestor de paquetes moderno.
- Scripts Lua integrados: fuentes `.lua` y sus versiones compiladas `.lub` / `.luo`.
- Entorno originalmente destinado a Windows; los metadatos de las imágenes registran Adobe Photoshop CS5 en Windows.
- Opcional: un paquete y una configuración de destino expuestos mediante `S3DStartUpOptions.PackURI` y `S3DStartUpOptions.ConfigURI`.

1. Copia esta carpeta en un espacio de trabajo de Shiva3D.
2. Abre `Project.cfg` y la pila de arranque `S3DStartup.stk` con el editor de Shiva3D.
3. Indica las dos variables de entorno de arranque con la ruta del paquete y la configuración que se van a lanzar.
4. Ejecuta `S3DStartup.stk`: la HUD `splash` muestra el logo, `MainAI` pasa del estado `loading` a `ready` y `system.launch(uri, curi)` inicia el destino.

## Estructura

- `S3DStartup.stk`, `S3DStartup.xml`, `S3DStartup.xsl`: paquete compilado de recursos de arranque y su informe de exportación / hoja de estilos.
- `Project.cfg`: estado del editor e identificadores de recursos recientes.
- `Games/loading.gam`, `Resources/AIModels/MainAI.aim`, `Resources/HUD/splash.hud`: definiciones del juego, del modelo de IA y de la HUD.
- `Resources/Scripts/`: controladores y estados Lua, con versiones compiladas `.lub` / `.luo` y fuentes `.bak` heredadas.
- `Resources/Textures/`, `Resources/Fonts/`: texturas en tiempo de ejecución (`.tga`, `.dds`) y datos de fuente.
- `Material/`: imágenes originales (`.jpg`, `.psd`) usadas para el splash y el logo.
- `Models/`: modelos de luces predeterminados y sus miniaturas.
- `Scenes/`: contenedor de escenas vacío.

## Aviso

Este software se ofrece "tal cual", sin ningún tipo de garantía. No se asume responsabilidad por errores, pérdida de datos o daños que puedan derivarse de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

## Recursos y referencias externas

No es necesario descargar recursos externos. Todas las texturas, fuentes y scripts que necesita el cargador están incluidos en el repositorio, y ningún archivo supera los 100 MB, por lo que no se proporciona ningún ZIP en Releases. Las únicas cadenas externas presentes son espacios de nombres estándar de Adobe/W3C en los metadatos XMP de las imágenes y el espacio de nombres público del W3C en la hoja XSL; no son dependencias del proyecto.

## Licencia

Licencia Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC-4.0). Consulta `LICENSE` para el texto legal completo.
