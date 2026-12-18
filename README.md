# Sistemas Informáticos · 1º DAW · Material y entorno de prácticas

Este repositorio contiene el **entorno Docker** de la asignatura y las **actividades** (`actividades/`). Tú solo lees de aquí; tu trabajo lo subes a **tu propio repositorio de entregas** (se crea solo, ver abajo).

## Para el alumnado

Necesitas Docker y una cuenta de GitHub. No hace falta instalar Git.

1. Crea una carpeta para la asignatura y descarga en ella el fichero `compose.yaml` de este repositorio.
2. Abre una terminal en esa carpeta y arranca el entorno (deja la terminal libre):
   ```bash
   docker compose up -d
   ```
3. Entra en el entorno:
   ```bash
   docker compose exec practica bash
   ```
4. **La primera vez**, escribe `iniciar`. Te pedirá tu nombre y email, iniciarás sesión en GitHub con un código desde el navegador y se crearán:
   - `/practica/material`: las actividades del profesor.
   - `/practica/entregas`: tu repositorio privado `si1daw-entregas` (el profesor queda invitado).
5. Cuando haya actividades nuevas, escribe `actualizar` y mira en `/practica/material/actividades/`.
6. Para entregar, trabaja en `/practica/entregas/` y sube con `git add`, `git commit` y `git push` (cada actividad indica su carpeta).
7. Al acabar: `exit` para salir y `docker compose down` para apagar. Tu trabajo se conserva en la carpeta `practica/` del portátil.

> En portátiles compartidos, ejecuta `gh auth logout` antes de irte y borra la carpeta `practica/` si no es tu equipo.

## Para el profesor (puesta en marcha, una vez)

1. Crea en GitHub un repositorio **público** llamado `si1daw-material` y sube todo esto.
2. Sustituye `TU_USUARIO_GITHUB` en `compose.yaml` (2 sitios) por tu usuario.
3. La Action `.github/workflows/imagen.yml` construye y publica la imagen en `ghcr.io/<tu_usuario>/si1daw-practica`. Tras la primera ejecución, entra en *tu perfil → Packages → si1daw-practica → Package settings* y comprueba que la visibilidad es **Public**.
4. Publica una actividad nueva: crea `actividades/actNN-nombre/` copiando `actividades/_plantilla/` y haz commit y push. Los alumnos la verán con `actualizar`.
5. Para recoger entregas, entra en el contenedor, haz `gh auth login` y ejecuta:
   ```bash
   bash /practica/material/profesor/recoger.sh /practica/alumnos act-navidad
   ```
   Acepta las invitaciones pendientes, clona o actualiza todos los repos de los alumnos y muestra una tabla con la última actividad, el número de commits y si existe la carpeta de esa actividad. Para dejar comentarios, usa Issues en el repositorio de cada alumno.
