# Contrato Técnico y Base LTS — LKFL

## 1. Kernel base de referencia
* **Rama:** Linux 6.18 (longterm)
* **Versión exacta fijada:** `6.18.70`
* **Origen oficial:** `https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.70.tar.xz`
* **Archivo de firmas:** `https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.70.tar.sign`
* **SHA-256 verificado:** `92226180b2aebb92a50e71842f84d94d032ac5bbca38adbb9fd975ddeba4c31c`

## 2. Reglas de aislamiento del árbol
1. El árbol fuente de Linux **no** se sube completo a `lkfl-proyect`.
2. Todo cambio de `LKFL` se mantiene como serie ordenada de parches en `patches/` listada en `patches/series`.
3. Ningún parche puede alterar el ABI estándar de Linux cuando `CONFIG_LKFL_COMPAT=n`.

## 3. Entorno actual de trabajo
* **Sistema anfitrión:** Windows (flujo temporal hasta cambio de equipo).
* **Extracción:** vía *symlinks* en `../lkfl-work/linux-6.18.70` (verificar enlaces rotos o rutas largas antes de exportar parches).

## 4. Política de actualización (rebase dentro de 6.18.x)
1. Al salir una revisión `6.18.y` superior a `6.18.70`, se descarga el nuevo tarball oficial y se actualiza el hash en este documento.
2. Se aplican en orden los parches de `patches/series` sobre un árbol limpio `linux-6.18.y`.
3. Si un parche falla (`git am` / `patch --dry-run`), se resuelve el conflicto sobre el nuevo árbol, se regenera el `.patch` con `git format-patch -s` y se actualiza el archivo correspondiente en `patches/`.
