# Guía de Contribución y Procedencia — LKFL

Gracias por contribuir a **LKFL (Linux Kernel Fork Landscape)**. Dado que este proyecto busca ser una base técnica reutilizable y auditable, todas las contribuciones deben cumplir estrictamente las reglas de procedencia limpia y licenciamiento descritas aquí.

---

## 1. Regla estricta de procedencia limpia (Anti-contaminación)

Para proteger el proyecto y a quienes lo adopten, queda **terminantemente prohibido** enviar código, estructuras, constantes o documentación que provengan de:

- Código fuente propietario o filtrado de terceros.
- Desensamblados, descompilaciones o ingeniería inversa no autorizada de binarios cerrados.
- Acuerdos de confidencialidad (NDA), betas privadas o material con restricciones contractuales.

### Qué sí se acepta
- Implementaciones escritas desde cero basadas en especificaciones públicas, estándares abiertos o comportamiento observable externo (*black-box*).
- Código derivado directamente del árbol oficial de Linux bajo **GPLv2**.
- Código de terceros con licencia compatible explícitamente documentada y autorizada antes de integrarse.

---

## 2. Developer Certificate of Origin (DCO)

Todo *commit* y parche enviado a `LKFL` debe incluir una línea `Signed-off-by` al final del mensaje:

```text
Signed-off-by: Tu Nombre <tu-correo@ejemplo.com>
```

Puedes añadirla automáticamente con:

```bash
git commit -s -m "tipo: descripción breve del cambio"
```

Al firmar un *commit*, certificas que tienes el derecho legal de aportar ese trabajo bajo la licencia aplicable del repositorio y que cumple la política de procedencia limpia de este documento.

---

## 3. Licencias por tipo de aporte

- **Parches del kernel (`patches/*.patch`):** deben ser compatibles con **GPL-2.0-only** (`GPLv2`) e incluir cabeceras SPDX cuando corresponda (`// SPDX-License-Identifier: GPL-2.0`).
- **Documentación y *scripts* auxiliares:** salvo que se indique lo contrario en `LICENSES/notes.md`, se aportan bajo la licencia declarada en su directorio correspondiente.

---

## 4. Flujo de trabajo y formato de parches

1. Crea una rama descriptiva desde `main`:
   - `docs/<tema>` para documentación.
   - `feat/<tema>` para nuevas primitivas o herramientas.
   - `patch/<tema>` para cambios destinados a `patches/`.
2. Mantén los cambios pequeños y enfocados en un solo objetivo.
3. Si modificas el kernel de referencia, exporta el cambio en formato estándar:

   ```bash
   git format-patch -s -1
   ```

   y actualiza el archivo `patches/series` respetando el orden de aplicación.
4. Verifica que toda opción nueva de configuración tenga `default n` y no altere el ABI estándar de Linux cuando esté desactivada.

---

## 5. Revisión y rechazo

Los mantenedores rechazarán sin excepción cualquier *Pull Request* o parche que:
- Carezca de `Signed-off-by`.
- Presente dudas sobre el origen legal del código.
- Introduzca dependencias propietarias o rompa la compilación con `CONFIG_LKFL_COMPAT=n`.