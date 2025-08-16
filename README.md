# Chamba DB

Base de datos para la aplicación móvil **Chamba**, una red social de empleo enfocada en conectar a personas sin estudios académicos con empresas que necesitan trabajadores operativos. Diseñada para **SQL Server 2019+**, con modelo relacional normalizado, soporte para postulaciones, chat, reputación y publicación geolocalizada de ofertas de trabajo.

---

## Tabla de contenidos
- [Objetivo y Alcance](#objetivo-y-alcance)
- [Requisitos](#requisitos)
- [Modelo de Datos (visión general)](#modelo-de-datos-visión-general)
- [Principios de Diseño](#principios-de-diseño)
- [Diagrama](#diagrama)
- [Tablas Clave](#tablas-clave)
- [Reglas de Negocio](#reglas-de-negocio)
- [Rendimiento y Seguridad](#rendimiento-y-seguridad)
- [Operación y Mantenimiento](#operación-y-mantenimiento)
- [Roadmap](#roadmap)
- [Cómo empezar](#cómo-empezar)
- [Licencia](#licencia)

---

## Objetivo y Alcance
**Objetivo:** crear una plataforma digital inclusiva que facilite el acceso al empleo para personas sin formación académica formal, a través de una app móvil de bajo requerimiento técnico.

**Incluye:** usuarios (trabajadores y empresas), perfiles simplificados, ofertas de trabajo, postulaciones, mensajes y sistema de calificaciones.

**Fuera de alcance:** nómina, contratos legales, procesos de pago integrados (posible integración futura).

---

## Requisitos
- **Motor:** SQL Server 2019+ (on-prem o Azure SQL).
- **Collation:** `SQL_Latin1_General_CP1_CI_AS`
- **Zona horaria:** UTC estándar; conversión en la app.
- **Backups:** FULL + DIFF + LOG.

---

## Modelo de Datos (visión general)
Módulos principales:
- **Usuarios:** tabla central para trabajadores y empresas.
- **Perfiles:** tablas separadas para cada tipo de usuario.
- **Ofertas:** empleos publicados por empresas.
- **Postulaciones:** vínculo entre trabajadores y ofertas.
- **Mensajería:** chat interno con control de lectura.
- **Reputación:** calificaciones mutuas después del empleo.

---

## Principios de Diseño
- Modelo relacional **normalizado (3FN)**.
- Identificadores con **UUID** (`NEWID()`).
- Integridad referencial con claves externas.
- Campos auditables: `fecha_registro`, `estado_cuenta`, `calificacion`, etc.
- Listas y atributos flexibles: ocupaciones, categorías, estado de postulación.

---

## Diagrama
> El diagrama ER debe colocarse en `img/Skills/bd/chamba_diagrama.png` dentro del repositorio.

![Diagrama ER](img/Skills/bd/chamba_diagrama.png)

---

## Tablas Clave
- **Usuarios:** base para autenticación, ubicación y tipo (trabajador/empresa).
- **PerfilesTrabajadores:** experiencia, edad, disponibilidad, habilidades.
- **PerfilesEmpresas:** nombre comercial, rubro, dirección.
- **Ofertas:** detalle del puesto, pago estimado, ubicación y categoría.
- **Postulaciones:** estado (`pendiente`, `aceptado`, `rechazado`), relación trabajador-oferta.
- **Mensajes:** texto entre usuarios; incluye `leído/no leído`.
- **Reseñas:** calificaciones cruzadas entre empleador y trabajador.

---

## Reglas de Negocio
1. Cada **usuario** puede ser trabajador o empresa, pero no ambos.
2. Las **ofertas** solo pueden ser creadas por empresas activas.
3. Un **trabajador** puede postular a múltiples ofertas, pero una vez aceptado se cierra la postulación.
4. Se permite **chat solo si hay postulación activa**.
5. Las **reseñas** solo se permiten si hubo una contratación aceptada.
6. Se controla disponibilidad inmediata con un campo booleano (`disponibilidad = 1`).

---

## Rendimiento y Seguridad
- **Índices por categoría**, `distrito`, y `id_oferta` en postulaciones.
- **Hash + salt** en contraseñas.
- Validación de `dni` y `ruc` opcional.
- Separación lógica de roles de lectura/escritura.
- Soporte futuro para RLS (Row-Level Security) por distrito.

---

## Operación y Mantenimiento
- Scripts para limpieza de ofertas vencidas.
- Auditoría de calificaciones sospechosas.
- Backup semanal + logs cada 15 minutos.
- Query Store activado para detectar cuellos de botella.

---

## Roadmap
- Soporte para microcursos y certificaciones básicas.
- Filtro por cercanía (geolocalización activa).
- Traducción a quechua y aimara.
- Integración con pagos (Yape, Plin).
- Gamificación para trabajadores estrella.

---

## Cómo empezar
1. Ejecuta el script `Chamba_DB_Structure.sql` en SQL Server Management Studio.
2. Carga datos iniciales: ocupaciones, distritos, categorías.
3. Conecta el backend móvil al modelo relacional.
4. Activa autenticación y roles por tipo de usuario.

---

## Licencia
MIT License – puedes usar este modelo como base en proyectos sociales o comerciales con reconocimiento al autor.
