---
name: ui-design
description: >-
  Design principles and a working order for building, restyling or
  reviewing user interfaces: layout and user flow, visual hierarchy,
  typography, color palettes with light and dark mode, spacing, depth
  and shadows, cards, and the states a finished app needs. Use whenever
  you create or change anything a user will look at, such as a web
  page, landing page, dashboard, form, component, HTML or CSS, React,
  Vue or Svelte views, or Tailwind styling, even if the user only asks
  to "build" a feature and never mentions design. Also use when the
  user says a UI looks ugly, boring, messy, cluttered, cheap or
  unfinished, asks to make it look professional or modern, asks for a
  design review, or runs /ui-design.
argument-hint: "[what to design, restyle or review]"
---

# UI design

Request given with the command, if any: $ARGUMENTS

Design is solving the user's problem, not decorating a page. Every
choice below serves one goal: the user understands the screen and
finds the next step without having to think.

If the project already has a design system, design tokens or a
component library, use them. Apply these principles inside that
system, and do not introduce a second palette, type scale or spacing
scale beside it.

## Principles

- **Do not make the user think.** People scan a page and click the
  first reasonable option. Make the right option the most obvious
  one. If a first-time user could ask "is this a button?", "where is
  the menu?" or "what happens when I click this?", the design is not
  finished.
- **Follow conventions.** Navigation at the top or on the side,
  buttons that look like buttons, a magnifying glass for search,
  primary actions on the right, profile and settings at the bottom of
  a sidebar. Users bring these expectations with them, and meeting
  them costs the user nothing. Conventional is not boring.
- **Less or more is the wrong question.** Ask what helps the user at
  this exact moment. Sometimes that is one button, sometimes a dense
  screen with filters, sliders and context. Simple means easy to use,
  not few elements. A minimal screen that hides what the user needs
  is bad design.
- **Hierarchy makes a busy screen simple.** One thing bold, one thing
  colored, the rest muted, so the eye has a place to land first. To
  emphasize one element, de-emphasize the ones around it.
- **Consistency carries a design.** One font, one set of grays, one
  radius for controls, one spacing scale. Even imperfect values look
  acceptable when they are applied consistently, and a page that
  looks like one product is a page whose numbers users trust.
- **Remove what does no job.** For each element ask whether it adds
  value or only distracts. Could spacing do what this border does?
  Does this animation tell the user anything?

## Working order

Work on one problem at a time, and start with whatever hurts the
user most. Polishing a layout that is wrong wastes the polish.

1. **Purpose and flow.** Name what the user comes to this screen to
   do. For a multi-step task, sketch the shortest path as a user
   flow and remove every step and click that is not needed. Offer a
   shortcut such as search for users who know what they want. Do not
   force a login before it is needed.
1. **Placement.** Fix where things go before how they look. What the
   user came for is the first thing visible. A control sits next to
   the thing it changes, so the user sees the effect without
   scrolling.
1. **One consistent system, in gray first.** Set the typography, a
   neutral palette, one border radius for controls and a larger one
   for cards, and the spacing scale. Style native controls so they
   match the page instead of the browser default. Separate with
   spacing and background shade before reaching for borders.
1. **Color and size only where they mean something.** A color used
   everywhere means nothing. Reserve the accent for the primary
   action, the data and whatever is switched on. Everything else
   stays gray.
1. **Context for values.** A bare number is meaningless. Give it a
   comparison such as the change against last week. Keep the value
   the largest thing and the context muted. Direction is not the
   same as good or bad: a falling bounce rate is good news.
1. **Fewer, better controls.** Cut every control that does the same
   job as another one. Update live instead of asking for "Apply".
   Use the control that fits the choice: a toggle for on or off,
   checkboxes for several of many, radio buttons or a segmented
   control for one of few. Label both ends of a slider with what the
   user trades.
1. **Depth and polish.** Layer shades and add shadows so the
   important elements come forward.
1. **What a finished app has.** See "States and feedback" below.

Before designing a common pattern such as pricing, onboarding,
checkout, a settings page or an empty state, recall how widely used
products solve it and start from that. Those solutions are tested on
millions of users.

## Reference files

Read the file for the part you are working on. Read all of them when
you build a whole page or do a full review.

| When you work on | Read |
| --- | --- |
| Font sizes, weights, text hierarchy, a wall of text | `references/typography.md` |
| Picking colors, a palette, light and dark mode | `references/color.md` |
| Padding, gaps, margins, grouping, alignment | `references/spacing.md` |
| A flat or boring UI, shadows, gradients, layering | `references/depth.md` |
| Cards, grids, lists, pricing tables, border radius | `references/cards.md` |

## States and feedback

Most of the difference between a demo and a product is in the states
nobody designs at first.

- **Hover and focus** on everything clickable, so it says it is
  clickable before the click. Highlight table rows on hover so the
  user keeps their place. Keep a visible keyboard focus style.
- **Selected and active** states that are unmistakable: a lighter
  container around the active tab, not only a color change in the
  text.
- **Empty states** that tell the user how to move forward. "No data"
  is accurate and useless. Say what belongs here and offer the
  action that creates it.
- **Loading states** that name the step and show real progress. A
  silent spinner makes three seconds feel endless.
- **No results** that suggest a correction or nearby results, so a
  typo does not end the visit.
- **Missing data** told honestly. A listing without ratings is
  "New", not "0 stars" and not a gap.
- **Missing media** replaced by a placeholder of the same size, so
  the layout does not jump or collapse.
- **Reassurance beside the action.** Find what worries the user just
  before a click and answer it right under the button: "Cancel
  anytime", "No card needed", "You will not be charged yet".
- **Light and dark mode.** Many users use light mode. Offer both or
  follow the system setting, and check each color in both.
- **Wayfinding** in larger apps: breadcrumbs, search, icons beside
  nav labels, and logos or avatars next to names, because people
  recognize a picture faster than they read a word.

## Data, charts and tables

- A chart answers its question in a second. Give it an axis with
  soft grid lines for scale, a tooltip with the exact value and a
  muted comparison series such as a dashed gray line for the
  previous period.
- Pick the chart type for the user. Do not offer a chart type picker.
- Use the accent color for the series that matters, and check its
  contrast in both themes. A color that reads well on a dark
  background can vanish on white.
- Right-align numbers in table columns so they compare down the
  column.
- Rows beat cards when the user compares numbers or reads names. See
  `references/cards.md`.

## Making content scannable

People do not read a screen, they scan it. Use headings and short
lists for key information. Underline or otherwise mark clickable
text. Show enough context to choose right the first time: a search
result with a snippet and a breadcrumb saves the user from opening
three tabs.

Group what belongs together. On a product page, price, variants,
delivery and the buy button form one group, and the long description
goes below it. When two buttons compete, give one of them the accent
color and leave the other neutral.

## Interaction and responsive behavior

- Transitions on hover and on state changes make an interface feel
  alive, for example a selection indicator that glides between tabs.
  Keep them short, and use animation to communicate, never to
  distract.
- Size with ratios and fluid values instead of fixed pixels: `flex`
  ratios, `clamp()`, viewport units and grid tracks, so a layout
  holds at every width. Check the result on a narrow screen.
- Keep primary actions in the same place on every page and at every
  screen size.
- Keep the main action within reach on long pages, for example a
  booking form with `position: sticky` that follows the scroll.
- Use `scroll-snap-type` and `scroll-snap-align` for carousels and
  horizontal lists instead of scripting them.
- Design for dynamic content. A number, name or description can be
  far longer than the sample. Let content shrink or wrap on purpose.

## Know when to stop

Taking an average design to good is cheap and worth it on every
screen. Taking a good design to exceptional costs many times more
for a difference few users notice. Spend the effort on the screens
and elements that matter most, and do not perfect details whose
outcome is not worth it.

## Check before you finish

- Is it immediately clear what this screen is for and what to do
  next?
- Does the most important element win, with nothing else competing
  for attention?
- Are font sizes, colors, radii and spacing taken from one small
  set of values?
- Is color used only where it means something?
- Does everything clickable have hover and focus states?
- Are the empty, loading, error and no-results states designed?
- Does it work in light and dark mode, and on a narrow screen?
- Zoom out and look at the whole screen at its real size. Hierarchy
  judged while zoomed in on one component is often wrong.

When you review an existing UI, report the problems in the working
order above, worst for the user first, and give a concrete fix for
each one.
