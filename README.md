# Satin

A light and dark theme for Multica. A narrow highlight gives primary actions a gently rounded edge. Small controls sit just above the surface. Reading areas, lists and navigation keep the app’s neutral palette.

## Try it

Download the release asset `theme.zip`. In Multica, choose **Settings → Appearance → Import theme → Theme file (.zip)**, inspect the prompt and select **Install and use**. Choose **Default** in the theme picker to switch back.

## Design

The finish is fixed at half depth. No additional preferences, fonts, images or network requests are needed. Primary actions lower by 0.75 CSS pixels and small controls by 0.5. System reduced motion keeps the light change without displacement. The app's reduced motion setting independently turns off transitions.

On clients that include [the additional theme anchors](https://github.com/multica-ai/multica/pull/13710), the issue dialog and [desktop draft tab](https://github.com/multica-ai/multica/pull/13882) share a recessed quick-assignment track, soft property buttons and a raised Create button. The dialog keeps its native height and tinted footer. In a draft tab, properties and actions share a row when space allows and wrap on narrower screens.

The chat composer follows the reading column and grows with the message. Only its add action gets a circular base. A text-labelled queue action can still grow wider than 32px.

The quick choices use warm, blue and green backgrounds for emoji in the three positions. In the desktop layout, hover or focus the selection to reveal its clear button. It remains visible on touch devices and narrow screens. The agent button in the floating chat uses the warm background and keeps its live status. Photos and initials retain their original backgrounds.

Older clients such as v0.17.2 lack the hooks for the assignment track, form sections, property pills, chat editor spacing, add key and segmented control. A client update is required to reproduce the full preview. This archive contains no application code.

## Develop

Edit `theme.css` and keep the manifest id `satin`. With a sibling checkout of [Multica](https://github.com/multica-ai/multica) and its dependencies installed, run the following from this directory.

```sh
./package.sh
pnpm -C ../multica theme:check ../multica-satin/theme.zip
pnpm -C ../multica theme:preview ../multica-satin/theme.zip --out ../multica-satin/preview
```

Review both previews and test creating an issue and composing a chat in both modes. Compare hover, keyboard focus, press and disabled states. Verify the theme can be switched off while a draft is open. Recheck the [theming guide](https://github.com/multica-ai/multica/blob/main/docs/theming.md) for changes to the beta API.

For the issue layout, check these cases at default density and zoom:

- In a full-width desktop draft (736px form), select an agent and enter one line. The editor keeps its 96px minimum. The Create button sits beside the default properties without a separate tinted block. Narrow the window and check that wrapped actions stay reachable.
- In the compact dialog on a large screen, select an agent and enter a one-line title and four short paragraphs. The dialog follows the app's 416px height. Check that a wrapping title, extra properties and the run notice leave the footer accessible. Tab to the selected agent's clear button and activate it.

For an approved release, bump the manifest version, run the checks above, then tag the reviewed commit with its version prefixed by `v`. The workflow builds only the two theme files. The [store](https://github.com/multica-ai/multica-themes/blob/main/CONTRIBUTING.md) checks the release before listing it.

## License

MIT
