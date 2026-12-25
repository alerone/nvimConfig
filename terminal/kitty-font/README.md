# Gatito de la statusline

<img src="kitty-statusline.svg" width="96" alt="Cara de gatito naranja">

Sale en la statusline de Neovim cuando el archivo tiene cambios sin guardar.
Un terminal solo pinta caracteres, así que el dibujo está convertido en una
fuente, **Kitty Statusline**, que solo contiene el gatito. Sin ella se ven
cuadraditos en su lugar.

## Linux

Desde la raíz del repo:

```bash
./installation/install-kitty-font.sh
```

Instala la fuente en `~/.local/share/fonts`, sin `sudo`. Después cierra todas
las ventanas del terminal y ábrelo de nuevo.

La mayoría de terminales la usan solos como fuente de reserva. Si el tuyo no,
añade `Kitty Statusline` a sus fuentes de reserva. En kitty, por ejemplo, en
`kitty.conf`:

```
symbol_map U+10CA70-U+10CA71 Kitty Statusline
```

## Windows Terminal (también con WSL)

1. Abre `KittyStatusline.ttf` en Windows y pulsa **Instalar**.
2. En el `settings.json` de Windows Terminal, añádela detrás de tu fuente:

   ```json
   "font": { "face": "Hack Nerd Font Mono, Kitty Statusline" }
   ```

3. Cierra **todas** las ventanas de Windows Terminal y ábrelo de nuevo.

## Comprobar que funciona

En bash o zsh debería salir el gatito:

```bash
printf '\U0010CA70\U0010CA71\n'
```

## Detalles

- Son dos caracteres, `U+10CA70` (mitad izquierda) y `U+10CA71` (mitad derecha),
  para que ocupe dos columnas y se vea más grande.
- Las medidas están ajustadas a Hack Nerd Font Mono en negrita.
- El color lo pone `lua/plugins/statusline.lua`, no la fuente.
- `kitty-statusline.svg` es el dibujo original. Editarlo no cambia la fuente:
  habría que volver a generarla.
