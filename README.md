# LKFL — Linux Kernel Fork Landscape

**LKFL** es una bifurcación experimental y minimalista del kernel Linux enfocada en ofrecer primitivas neutras de compatibilidad entre sistemas operativos mediante parches auditables y modulares, sin convertirse en una distribución completa.

> **Aviso de no afiliación:** `LKFL` es un proyecto independiente. NO está afiliado, patrocinado ni avalado por The Linux Foundation, Linus Torvalds, Canonical Ltd. (responsable de la herramienta *Landscape*), ni Microsoft Corporation. Las marcas mencionadas pertenecen a sus respectivos dueños y se citan únicamente con fines técnicos y de interoperabilidad.

---

## Principios de diseño

1. **Kernel reutilizable, no distribución:** se entrega como documentación, herramientas de *rebase* y series de parches (`patches/`) aplicables sobre versiones LTS de Linux.
2. **ABI estándar intacto por defecto:** toda funcionalidad nueva se aísla detrás de opciones `Kconfig` desactivadas por defecto (`CONFIG_LKFL_COMPAT=n`).
3. **Delta mínimo:** se priorizan primitivas genéricas de bajo nivel (cargadores de formato, espacios de nombres, sincronización y traducción de errores) frente a código monolítico en espacio de kernel.
4. **Procedencia limpia:** cero copias de código propietario, desensamblados no autorizados ni material procedente de filtraciones.

---

## Estructura del repositorio

```text
lkfl-proyect/
├── README.md                 # Descripción general y avisos legales
├── CONTRIBUTING.md           # Reglas de procedencia, DCO y flujo de parches
├── LICENSE                   # Licencia base del proyecto (GPLv2)
├── Documentation/
│   └── lkfl/
│       └── contract.md       # Especificación técnica y límites del fork
├── LICENSES/
│   └── notes.md              # Matriz de licencias por componente
└── patches/
    └── series                # Orden de aplicación de parches sobre LTS