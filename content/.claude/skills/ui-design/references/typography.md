# Typography

Most of a UI is text and buttons, so typography gives the largest
share of the result for the least effort. Strip the font styles from
any good interface and it stops working: the selected tab vanishes
and the feed turns into one block of text.

## Few sizes, three levers

Hierarchy comes from size, weight and color together, so very few
sizes are needed. Text of the same size looks like several different
sizes once weight and lightness change.

- Pick one base size, 14px or 16px, at regular weight.
- Design everything in that size first.
- Go 2px up or down only where it is clearly needed. Base, one
  smaller and one or two larger sizes cover almost every app screen.
  Marketing pages need a few larger display sizes on top.
- Before adding a size, try weight or color.

## Emphasize by de-emphasizing

The primary text is already at the highest contrast there is. To
make it stand out, lower the contrast of what surrounds it.

- Primary text: high contrast, but not pure white on pure black,
  which is harsh on the eyes. Around 90 to 95% lightness on a dark
  background.
- Secondary text: muted, around 60 to 70% lightness on a dark
  background. It must stay readable.
- Check small muted text at its real size. If it gets hard to read,
  give it more weight instead of more size.
- Large bold text can be too heavy. When you increase the size,
  consider lowering the weight.

Mirror the lightness values for light mode as described in
`color.md`.

## Stand out and stand alone

A title should not only be bigger than the text around it, it should
also read as separate from the group it introduces. The eye groups
elements by proximity, size, color, weight and shape, and a
difference in size or color alone can stay ambiguous. A clear
difference in spacing settles it. Use these levers together to group
and to separate.

Line height adds space above and below each line of text. That space
often already provides the gap between a title and the text below
it, so account for it before adding margins.

## Set it up as variables

Use `rem` for font sizes so the text follows the user's browser
setting. Define the scale once and use it everywhere.

```css
:root {
  --font-family: "Inter", system-ui, sans-serif;
  --text-sm: 0.75rem;
  --text-base: 0.875rem;
  --text-lg: 1rem;
  --text-xl: 1.25rem;
  --leading: 1.5;
  --weight-regular: 400;
  --weight-medium: 500;
  --weight-bold: 700;
}
```

The values are an example for a 14px base. Any widely used, clean
typeface works. Use one family for the whole product, and make sure
buttons, inputs and selects inherit it, because browsers give
controls their own font by default:

```css
button, input, select, textarea {
  font: inherit;
}
```

## Document hierarchy is not visual hierarchy

Choose heading tags for the structure of the document and style them
for what the user should look at. Not every `h1` shares one style,
and the element the user focuses on is often not a heading at all.
On a statistics card the number is the largest element and its label
is small and muted, although the label is the heading.

## Fixing a wall of text

When a component shows many values at once, such as a boarding pass,
an order summary or a profile:

1. Set everything to one muted style, so nothing shouts.
1. Ask what the user needs first, and bring those few values to the
   top in the high contrast color.
1. Drop labels that add nothing. A logo, an icon or the format of
   the value often says the same. A flight number needs no "Flight
   number" label.
1. Emphasize the short form people scan for, such as an airport code
   instead of the full city name.
1. Group related values and put clear spacing between the groups, so
   the component reads as separate pockets of information.
1. Give values of the same kind the same style.
1. Use color for status only where people already know the code,
   such as green for "on time".

## Checks

- Font size is relative to the neighbors. Zoom out and look at the
  whole screen to see whether two elements compete for attention.
- Try the design with long and short dynamic values.
- Show the result to someone else when you can. Ask which element
  they see first.
