# Turnos del taller

Este repositorio recibe las solicitudes de turno de la página web del taller.
Cada solicitud es un **issue** con la etiqueta `turno`.

## Para el empleado

1. Entrá a la pestaña **Issues** y filtrá por la etiqueta `turno`.
2. Cada issue trae: cliente, fecha preferida, tipo de servicio, moto y detalle.
3. Respondé en el mismo issue para confirmar o proponer otro horario.
4. Cambiá la etiqueta según el estado:
   - `turno` → solicitud nueva
   - `confirmado` → turno acordado
   - `reprogramar` → hay que cambiar fecha u horario
5. Cuando se termina el trabajo, cerrá el issue.

### Recibir avisos por mail
Apretá **Watch → All Activity** (o **Custom → Issues**) arriba a la derecha del repo.
GitHub va a mandar un mail por cada solicitud nueva.

## Para el dueño

- La página usa el repositorio configurado en `const repo='USUARIO/REPO'` dentro del código de la página.
- Si el repo es **privado**, el cliente que envíe el formulario no podrá crear el issue (GitHub le dirá que no existe). Para que cualquier cliente pueda enviar, el repositorio debe ser **público**. Por eso no cargues datos sensibles (teléfono, dirección) en los issues.
- Para entrar a un repo público con datos de clientes con más cuidado, conviene usar un servicio intermedio que cree los issues (ver más abajo).

## Puesta en marcha

Con la GitHub CLI (`gh`) instalada y sesión iniciada:

```bash
bash setup.sh NOMBRE-DEL-REPO
```

Crea el repositorio, sube estos archivos y crea las etiquetas.
