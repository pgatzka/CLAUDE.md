# Color

Color is the easy part of a UI once it is reduced to a few shades.
The hard part is to stop adjusting and pick something that works.

## The colors a UI needs

- **Neutrals** for backgrounds, text and borders. They cover most of
  the interface.
- **One brand or primary color** for the main action and a little
  character.
- **Semantic colors** for states, such as success, warning and
  error, only where a state has to be communicated.

Most of the work is shades of the neutrals, not more hues.

## Use a format you can reason about

Hex and RGB hide the relation between two shades. In HSL and OKLCH a
shade is one number.

- `hsl(h s% l%)`: hue 0 to 360, saturation 0 to 100%, lightness 0 to
  100%. With saturation at 0 the hue does not matter and the color
  is a neutral gray.
- `oklch(l c h)`: lightness 0 to 1, chroma from 0 upward, hue 0 to
  360. UI colors rarely need a chroma above 0.15 to 0.2. Equal
  lightness steps look equal to the eye, and very dark and very
  light shades keep their color, where HSL washes them out. Tailwind
  CSS defines its default palette in OKLCH since version 4.

Prefer OKLCH for a new palette. HSL is fine when the project already
uses it. Do not build a palette in hex.

## Neutral palette, dark mode

Create shades by changing lightness only.

| Token | Lightness | Use |
| --- | --- | --- |
| `--bg-dark` | 0% | Page base |
| `--bg` | 5% | Cards and surfaces |
| `--bg-light` | 10% | Raised and important elements |
| `--text` | 95% | Headings and important text |
| `--text-muted` | 70% | Everything else |

Lighter surfaces look closer to the user, so keep the lightest shade
for what matters. In dark mode shadows are weak, and this lighter
shade is what creates depth. Do not use 100% lightness for text; it
is harsh on the eyes.

## Light mode

1. Start by subtracting every lightness value from 100.
1. Then correct by eye. Light comes from above, so the raised
   element must still be the lightest. Swap the background shades so
   that `--bg-dark` stays the darkest and `--bg-light` the lightest
   in both themes: 90%, 95% and 100%.
1. Text becomes about 5% for `--text` and 30% for `--text-muted`.

Name tokens by role so that the name is true in both themes.
`--bg-dark` and `--bg-light` keep their meaning. For text, use names
like `--text` and `--text-muted`, not `--text-white`.

## Variables and theme switching

```css
:root {
  --bg-dark: oklch(0.1 0 264);
  --bg: oklch(0.15 0 264);
  --bg-light: oklch(0.2 0 264);
  --text: oklch(0.96 0 264);
  --text-muted: oklch(0.76 0 264);
  --border: oklch(0.4 0 264);
  --border-muted: oklch(0.3 0 264);
  --highlight: oklch(0.5 0 264);
  --primary: oklch(0.76 0.1 264);
}

@media (prefers-color-scheme: light) {
  :root {
    --bg-dark: oklch(0.92 0 264);
    --bg: oklch(0.96 0 264);
    --bg-light: oklch(1 0 264);
    --text: oklch(0.15 0 264);
    --text-muted: oklch(0.4 0 264);
    --border: oklch(0.6 0 264);
    --border-muted: oklch(0.7 0 264);
    --highlight: oklch(1 0 264);
    --primary: oklch(0.4 0.1 264);
  }
}
```

The numbers are a starting point to adjust by eye, not fixed values.
For a manual switch, put the second theme under a class or a `data-`
attribute on the root element and toggle it. How the switch is wired
depends on the framework. Defining the tokens is the design work.

Use only the variables in components, never raw color values.

## Borders, gradients and highlights

- A border is clearly visible but not distracting. Often a different
  background shade separates well enough, and a thin border is all
  that is left to add, or none.
- A subtle vertical gradient from `--bg-light` to `--bg` makes a
  surface look lit from above. If it distracts, tone it down and
  show the full gradient on hover.
- A lighter top border, the highlight, sells that effect.
- Check these in light mode separately. A highlight copied from dark
  mode reads as a plain border there: raise it to full lightness,
  let the remaining border blend into the card and let a shadow do
  the separation.

Shadows are covered in `depth.md`.

## Hue and saturation

Decide hue and chroma last. Once the lightness structure works, most
hues work.

- Tint the neutrals with a little of the brand hue instead of using
  pure gray: a small chroma for a cool or a warm feel.
- To try another brand color, change the hue and keep the lightness.
- After any change, check the primary color on buttons and hover
  states in both themes.

## Color with a job

- Design in gray first. Add color only where it means something: the
  primary action, the data, the element that is switched on.
- When blue marks the export button, the active tab, the page
  numbers and the chart, it marks nothing. Pick the one or two jobs
  the accent has and make the rest neutral.
- Good and bad can be shown with shade and an arrow instead of red
  and green. Whether a change is good depends on the metric, not on
  its direction.
- Use color coding where users know it from the real world, such as
  status colors.
- An accent may need a different hue per theme. Yellow reads well on
  a dark background and disappears on white.
