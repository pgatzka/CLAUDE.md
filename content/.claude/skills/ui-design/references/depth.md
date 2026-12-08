# Depth

A clean UI that feels flat or boring rarely needs more elements. It
needs depth: a few shades of one color in layers, and shadows.
Elements that look closer to the user look more important, so depth
is hierarchy as well as decoration.

## Step one: layers of shade

Create three or four shades of the same color with small lightness
steps, and stack them. The palette is described in `color.md`.

- The page gets the darkest shade, `--bg-dark`.
- Sections and cards get the middle shade, `--bg`.
- Interactive and important elements get the lightest, `--bg-light`:
  the selected tab, inputs and dropdowns, the chosen option.

This order holds in light and dark mode. In light mode, a page that
is slightly darker than white lets white cards come forward.

- When a lighter surface sits under text or an icon, raise the
  lightness of that text too, or it looks muted against it.
- Once shade separates the layers, borders on the lighter elements
  can go.
- If every element comes forward, none does. After raising the main
  elements, push the less important ones back with a darker shade. A
  large table at the bottom of a dashboard can sit lower than the
  summary cards above it.

## Step two: shadows

A realistic shadow has two parts: a light edge on top, where the
light hits, and a dark shadow below. Below the element, combine a
short dark shadow with a longer, softer one. A single plain shadow
looks artificial.

```css
:root {
  --shadow-s:
    inset 0 1px 2px #ffffff30,
    0 1px 2px #00000030,
    0 2px 4px #00000015;
  --shadow-m:
    inset 0 1px 2px #ffffff50,
    0 2px 4px #00000030,
    0 4px 8px #00000015;
  --shadow-l:
    inset 0 1px 2px #ffffff70,
    0 4px 6px #00000030,
    0 6px 10px #00000015;
}
```

The values are a starting point. Define separate shadow variables
per theme, since the alpha values that work on a dark background
differ from those for a light one.

- Two levels are enough for most interfaces. The small one looks
  most natural, so use it as the default.
- Use a bigger shadow for the element that should stand out most,
  and on hover to lift a card.
- Shadows work best in light mode. In dark mode the lighter shade
  does most of the work.

## Raised and sunken

- **Raised:** lighter shade, light inset edge on top, dark shadow
  below. Use it for the selected option and the primary card.
- **Sunken:** darker shade, dark inset shadow on top and a light
  inset edge at the bottom. Use it for wells that hold content, such
  as the track of a progress bar, a table area or an input. The fill
  of a progress bar then looks raised inside its track.

```css
.sunken {
  background: var(--bg-dark);
  box-shadow:
    inset 0 2px 2px #00000030,
    inset 0 -1px 1px #ffffff20;
}
```

## Gradients and highlights

- A linear gradient from a lighter shade at the top to a darker one
  at the bottom, together with a light inner edge on top, looks like
  a surface lit from above. It works well on buttons, selected tabs
  and cards.
- Keep gradients subtle and between neighboring shades. A gradient
  on the primary button or on a border can make it stand out.
- When changing the brand color, change the hue and keep the
  lightness steps, so the depth stays intact.

## Applying it to a flat component

1. Wrap related content in a surface one shade lighter than the
   page.
1. Give the interactive or selected elements the lightest shade.
1. Round the corners and add padding.
1. Add the small shadow, and a larger one for the main element.
1. Replace borders and tags that only marked importance with a
   lighter shade.
1. While you are there, fix hierarchy and placement: improve weak
   typography, move a stray button to the right and into the group
   it belongs to, remove a heading that states the obvious, and add
   an icon to options that would benefit from one.

A few lines of CSS per component are enough. Depth is cheap, which
is why it is worth doing even on small elements like radio buttons.
