# Cards

A card is everything about one thing, grouped together. It makes a
set of information easier to process, but a box by itself fixes
nothing.

## What makes a card

- **Fix the layout first.** If a card needs its box to hold
  together, the content inside is not organized. A list of labels of
  the same size with the same gap stays a list with a border around
  it. Build the hierarchy and grouping inside, and the box becomes
  optional.
- **A card makes sense in isolation.** If the chunk would still mean
  something on another page, it is a card. A menu with rounded
  corners, border and shadow is not one.
- **A box is not required.** A thumbnail with its own edge and
  neatly arranged text below it reads as a card without any
  container. Dropping the box and the padding around the image
  leaves more room for the image and the text.

## Strength follows importance

Give the strongest treatment, a lighter shade and a shadow, to the
most interactive element on the page, such as the booking form. Give
informational boxes a thin border at most. See `depth.md`.

## Radius and padding

- The size of the corner radius is a brand choice, not a function of
  the card size. Sharper looks more serious, rounder looks
  friendlier. Pick one value and keep it.
- Choose radius and padding together, and start with padding at
  least as large as the radius. A large radius with small padding
  lets the content poke into the corners.
- For a card inside a card with a small gap, the corners look even
  only when the inner radius equals the outer radius minus the
  padding. With larger padding that formula goes to zero or below,
  and a small fixed radius such as 8px or 12px looks right. One line
  covers both cases:

  ```css
  .inner {
    border-radius: max(calc(var(--outer-radius) - var(--padding)), 8px);
  }
  ```

- For smoother corners like those of app icons, there is
  `corner-shape: squircle`, but at the time of writing only Chromium
  based browsers support it. Use it as an enhancement on top of
  `border-radius`.
- Equal padding looks larger at the top of a card, because line
  height adds space above the first line of text. The declaration
  `text-box: trim-both cap alphabetic` trims a line to its letters.
  Browser support is not complete yet, so check it for the browsers
  you target, or reduce the top padding slightly instead.

## Content

- **Cut fields.** A card in a list is not the detail page shrunk
  down. For every field ask: would someone still click without it?
  If yes, remove it.
- **Emphasize the one thing users want to know,** and give that
  number context, as on a statistics card.
- **Reassure beside the button.** Answer the user's worry right
  under the action: "Cancel anytime" on a pricing card, "No card
  needed" on a signup form, "You will not be charged yet" on a
  booking form.
- **Handle the gaps.** Show a placeholder of the same size when
  there is no image or while it loads. Show "New" for a listing
  without ratings instead of a zero or an empty spot.
- **Icons on media** such as a bookmark must work on the brightest
  and the darkest image. Give them a dark fill with a white edge, or
  the reverse, or put them in a circle.
- **A clickable card with a button in it.** A button cannot go
  inside a link. Make the card the link and position the button on
  top of it as a sibling, not as a child.

## Grids of cards

- The vertical gap between rows needs to be larger than the
  horizontal gap between columns, about double. The text under each
  card otherwise appears to belong to the card below.
- Give the cards equal width with grid tracks.
- Align the parts across cards when their content differs in length.
  `margin-top: auto` pushes a button to the bottom of each card.
  When more parts have to line up, such as price, button and feature
  list, let the cards share their rows with
  `grid-template-rows: subgrid`.
- When all cards have the same size, nothing says where to start.
  Make one larger to mark it as the first read. A larger card can
  switch to a different layout to use its room.

## Guiding a choice

On pricing cards, let the design make half the decision:

- One filled button, the others outlined, so there is one obvious
  next step.
- A colored border on the recommended plan.
- A lighter shade behind it so it comes forward.

## Cards or rows

Ask what the user is doing right now.

- **Picking with the eyes:** use cards in a grid. Images do the
  selling, as with video thumbnails, album covers or rooms.
- **Comparing numbers or reading names:** use rows. People compare
  down a column much faster, even if a table looks plainer. Finding
  the cheapest flight in a grid of cards is hard work.

One page can use both: albums as covers, songs as rows.
