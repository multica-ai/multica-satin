# Satin

A light and dark theme for Multica. A narrow highlight gives primary actions a gently rounded edge. Small controls sit just above the surface. Reading areas, lists and navigation keep the app’s neutral palette.

## Try it

Download the release asset `theme.zip`. In Multica, choose **Settings → Appearance → Import theme → Theme file (.zip)**, inspect the prompt and select **Install and use**. Choose **Default** in the theme picker to switch back.

## Design

The finish is fixed at half depth. No additional preferences, fonts, images or network requests are needed. Primary actions lower by 0.75 CSS pixels and small controls by 0.5. System reduced motion keeps the light change without displacement. The app's reduced motion setting independently turns off transitions.

On clients that include [the additional theme anchors](https://github.com/multica-ai/multica/pull/13710), the compact issue dialog uses a recessed quick-assignment track, softer 28px fields and a 34px primary button above a tinted footer. Expanded and small layouts keep their own height limits. The real assignment picker, clear actions, keyboard shortcuts and run notice remain available. The chat composer follows the reading column and grows with the message. Only its add action gets a circular base. A text-labelled queue action can still grow wider than 32px.

The quick choices use warm, blue and green backgrounds for emoji in the three positions. In the desktop layout, hover or focus the selection to reveal its clear button. It remains visible on touch devices and narrow screens. The agent button in the floating chat uses the warm background and keeps its live status. Photos and initials retain their original backgrounds.

A local build of the v0.17.2 release accepts this archive. It displays the surface lighting and 32px send key, but lacks the new hooks for the assignment track, form sections, property pills, chat editor spacing, add key and segmented control. A client update is required to reproduce the full preview. This archive contains no application code.

## Develop

Edit `theme.css` and keep the manifest id `satin`. With a sibling checkout of [Multica](https://github.com/multica-ai/multica) and its dependencies installed, run the following from this directory.

```sh
./package.sh
pnpm -C ../multica theme:check ../multica-satin/theme.zip
pnpm -C ../multica theme:preview ../multica-satin/theme.zip --out ../multica-satin/preview
```

Review both previews and test creating an issue and composing a chat in both modes. Compare hover, keyboard focus, press and disabled states. Verify the theme can be switched off while a draft is open. Recheck the [theming guide](https://github.com/multica-ai/multica/blob/main/docs/theming.md) for changes to the beta API.

For an approved release, bump the manifest version, run the checks above, then tag the reviewed commit with its version prefixed by `v`. The workflow builds only the two theme files. The [store](https://github.com/multica-ai/multica-themes/blob/main/CONTRIBUTING.md) checks the release before listing it.

## License

MIT
