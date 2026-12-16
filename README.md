# Reformation · Character studies

Open **Preview.html** in a WebGL 2 browser. It works offline. Select a character or name to isolate it, drag to rotate, scroll to zoom, and choose Portrait for a close-up. Escape restores the lineup.

The five GLBs in `models/` are standalone, Y-up, in meters, with the soles at ground level. These are stylized interpretations in fixed poses. The figures have separate mesh parts and solid-color materials. They have no rigs or animation. The plinths, outlines, and studio lighting belong to the preview.

## Regenerate

With Node 18 or newer, run the following in this folder.

```sh
npm ci --ignore-scripts
node figures.mjs
```

The generator builds each figure with Sculta 0.4.7, checks the exported part counts and topology, then writes the GLBs and embeds them in Preview.html using viewer.template. The two PNGs are stills from the viewer and are separate from this step.
