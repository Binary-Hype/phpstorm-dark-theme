# AGENTS.md

## Project

Binary Hype Theme is a JetBrains IDE dark theme plugin for PhpStorm and other IntelliJ Platform IDEs.

## Important files

- `BinaryHypeTheme.theme.json` — JetBrains UI theme definition.
- `BinaryHypeTheme.xml` — editor color scheme referenced by the theme JSON.
- `META-INF/plugin.xml` — plugin metadata and theme provider registration.
- `build.sh` — builds the installable plugin artifacts.
- `dist/Binary-Hype-Theme.jar` — generated plugin JAR.
- `dist/Binary-Hype-Theme.zip` — generated installable plugin ZIP.

## Build

Run:

```bash
./build.sh
```

The script:

1. Validates `BinaryHypeTheme.theme.json` as JSON.
2. Verifies required source files exist.
3. Creates `dist/Binary-Hype-Theme.jar` containing:
   - `META-INF/plugin.xml`
   - `BinaryHypeTheme.theme.json`
   - `BinaryHypeTheme.xml`
4. Creates `dist/Binary-Hype-Theme.zip` containing:
   - `Binary-Hype-Theme/lib/Binary-Hype-Theme.jar`
5. Verifies the generated JAR and ZIP contents.

## Install / test manually

Install the generated ZIP in JetBrains IDEs:

1. Open Settings / Preferences.
2. Go to Plugins.
3. Use Install Plugin from Disk.
4. Select `dist/Binary-Hype-Theme.zip`.
5. Restart the IDE if prompted.
6. Select the `Binary Hype Theme` theme.

## Theme conventions

- Theme name: `Binary Hype Theme`.
- Parent theme: `Darcula`.
- Main background: `#000000`.
- Primary foreground: `#EEFFFF`.
- Accent color: `#05c59b`.
- Soft border / selection color: `#1A1A1A`.
- Secondary foreground: `#B0BEC5`.
- Muted info / gray: `#546E7A`.

## File color backgrounds

File color backgrounds are intentionally very subtle:

- `FileColor.Green`: `#C3E88D0D`
- `FileColor.Yellow`: `#FFCB6B0D`
- `FileColor.Red`: `#F071780D`
- `FileColor.Blue`: `#05c59b0D`
- `FileColor.Violet`: `#C792EA0D`

Do not increase these back to strong opacity unless explicitly requested. These control the visible colored background rows for scopes such as `tests`, `node_modules`, `vendor`, and similar project-view file colors.

## Versioning

The plugin version lives in `META-INF/plugin.xml`:

```xml
<version>1.0.2</version>
```

Bump this when changing packaged theme behavior so JetBrains IDEs recognize a new plugin build.

## Editing rules

- Keep generated artifacts in `dist/` reproducible through `./build.sh`.
- Prefer editing source files, then run `./build.sh` to regenerate artifacts.
- Do not manually edit files inside generated JAR/ZIP artifacts.
- Keep the theme JSON valid and compatible with JetBrains theme keys.
- Keep alpha-channel colors in `#RRGGBBAA` form when adjusting transparency.
- Avoid adding unnecessary dependencies; the build currently needs only Bash and Python 3.
