# Changelog

## 2026-12-27

### Defi

- Caps + WASD mueve el foco y Caps + Cmd + WASD mueve la ventana, igual que las flechas. Dentro del scratchpad, Caps + WASD pasa de una ventana a otra.
- Caps + Q / E cambia al ancho anterior o siguiente.
- Caps + Cmd + Q / E mete la ventana en una pila o la saca.
- Caps + Shift + W / S sube o baja el workspace.
- Caps + Option + una letra abre una app. Antes era con Caps + Cmd.
- Caps + Espacio muestra u oculta el scratchpad. Caps + Cmd + Espacio mete o saca la ventana.
- `scratchpad.sh` apaga `focus_follows_mouse` mientras el scratchpad tiene el foco. Así no queda detrás al mover el ratón.
- Caps + ` abre el overview. Si ya está abierto, va a lo seleccionado.
- Cmd + Tab recorre las ventanas de la misma app. Ya no abre el selector de apps de macOS.
- Caps + K muestra u oculta la chuleta.
- Las ventanas sin foco se oscurecen un 50 %.

### Karabiner

- Caps Lock envía Ctrl + Option derechos, el `mod` de Defi. Option izquierdo queda libre para abrir apps.

## 2026-12-25

### Defi

- El `mod` es Ctrl + Option, el de serie.
- Caps + Shift reordena los workspaces y cambia de monitor.

### Karabiner

- Caps Lock envía Ctrl + Option, el `mod` de Defi.

## 2026-12-21

### Defi

- Caps + Cmd + S mete la ventana en el scratchpad o la devuelve a la tira.
- Caps + Cmd + una letra abre una app. Ghostty abre la ventana nueva en la copia que ya está abierta. Claude abre una ventana de Claude Code.
- Una regla abre Finder y Ghostty al 50 % de ancho.
- `toggle-wheel.sh` cambia el modificador de la rueda entre `"none"` para el trackpad y `"cmd"` para el ratón. Una notificación indica el modo.
- `mouse_follows_focus` lleva el puntero a la ventana que enfocas con el teclado.

## 2026-12-20

### Defi

- La chuleta ya no aparece al mantener el modificador.

## 2026-12-19

### Defi

- Las columnas nuevas miden el 50 % de ancho, y el 90 % en la pantalla del portátil.
- Los anchos predefinidos son 50, 75 y 100 %, y en el portátil 50, 90 y 100 %.
- La columna se centra solo si no cabe, y siempre si está sola.
- Las ventanas tienen 12 puntos de separación.
- El foco sigue al ratón sin retraso.
- Tres dedos en el trackpad mueven la tira sin modificador, con `scroll_gesture_speed` a 2.75. Cuatro dedos hacia arriba abren el overview.
- El overview muestra las ventanas al 30 %, se amplía al pellizcar y no tiene barra de búsqueda.
- Las animaciones no rebotan, con `damping_ratio` a 1 y `stiffness` a 300.
- Las ventanas no tienen borde. Las que no tienen el foco se oscurecen un 15 %.
- La barra de menús usa el indicador `box` y no iguala el ancho de los workspaces.
