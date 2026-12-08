# Spacing

The main job of spacing is to group and to separate, so users can
tell what belongs together without thinking. Equal spacing between
everything makes a screen look cluttered, because every element
seems related to every other.

## A scale in rem

Use `rem` so spacing scales with the font size, and move in steps of
0.25rem (4px at the default size). Never guess a pixel value.

```css
:root {
  --space-1: 0.25rem;
  --space-2: 0.5rem;
  --space-3: 0.75rem;
  --space-4: 1rem;
  --space-5: 1.25rem;
  --space-6: 1.5rem;
  --space-8: 2rem;
  --space-12: 3rem;
}
```

Three values do most of the work: 0.5rem, 1rem and 1.5rem. With 2rem
for sections they cover most gaps, margins and padding. The same
values make well balanced border radii.

## Which value where

These are habits that usually work, not laws. Spacing depends on the
context.

| Purpose | Typical value |
| --- | --- |
| Closely related elements, such as title and subtitle | Below 1rem, often 0.5rem |
| Padding, and gaps between sibling buttons or list items | 1rem |
| Between distinct groups | 1.5rem to 2rem |
| Between sections, and padding of large containers | 2rem and more |

## Procedure

1. Break the UI into groups. A title and its text are one group, a
   set of options the next, the action buttons a third.
1. Give the container a generous padding.
1. Separate the groups with a large gap.
1. Set the spacing inside each group, tighter for elements that are
   closer in meaning. A title and its author sit closer together
   than the title and the description.
1. Review the padding of the container once the inside is done. It
   often can go one step down.

## Rules

- **Consistency first.** The same relation gets the same value
  everywhere. Consistent spacing with imperfect numbers still reads
  as orderly. Random spacing does not.
- **Start too big and reduce.** Begin with a generous value such as
  1.5rem and decrease it, not the other way round. A little extra
  space only makes things easier to read, while tight spacing hurts
  usability. If you have the room, use it.
- **Inner is smaller than or equal to outer.** The space between
  elements of a group never exceeds the space around the group. In a
  button, the gap between icon and label is smaller than the
  horizontal padding. Elements get more space between them than
  around them only when they serve different purposes, like two
  separate actions in one pill.
- **Match the gap to the padding.** Sibling buttons with 1rem
  horizontal padding and a 1rem gap between them look balanced. The
  same holds for cards: a gap equal to their padding is a good
  start.
- **Judge at real size.** While zoomed in, everything looks more
  spacious than it is.

## Optical balance

- Text takes more visual room horizontally than vertically, so equal
  padding on all sides makes a button look bloated. Use a smaller
  vertical padding and two to three times that value horizontally.
- A container that stacks several elements vertically needs real
  vertical padding. Equal padding on all sides works there.
- Rows of options should have the same height even when their
  controls differ. A row with a small toggle needs a minimum height
  to line up with rows that hold inputs.
- Line height adds space above and below text, so equal padding can
  look larger at the top. See `cards.md` for the fix.

## Alignment and distribution

- In a row with a label on one side and a control on the other, use
  `justify-content: space-between` instead of a fixed gap, so the
  controls line up along one edge.
- Put the main action where users expect it, usually on the right.
- Give sibling cards equal width with grid or flex instead of
  letting their content size them.
- Make icon buttons proper squares.
