# Reformation

## Chapter I · Who takes the first step?

Enter a Renaissance print shop as Martin Luther. Interpret a passage, answer Erasmus and explain his objection before sending each page to press. The chapter explores grace, human ability and election. The meeting is fictional. The dialogue paraphrases a controversy conducted in print in 1524–25.

![Luther and Erasmus in the print shop](Chapter.png)

The chapter loops a vocal-free arrangement of [A Mighty Fortress Is Our God](game/fortress.ogg) for synthesized flute, organ and plucked strings. The tune and harmonies follow the public-domain [Open Hymnal score](https://openhymnal.org/Lyrics/A_Mighty_Fortress_Is_Our_God-Ein_Feste_Burg_Isorhythmic.html).

### Play offline

Open the root project.godot in Godot 4.5.1 and press F5. The five character models are already included. Node is only needed to regenerate the gallery.

- Click a response or use the number keys. Use Tab and Enter to move and select.
- Choose **Source notes** or press N to compare the writers. Escape returns to the current page.
- Revise any mistaken line. The final reader accepts a choice or a sentence of your own. Writing is compared locally with an example and disappears on replay or exit.

### Check and export

With Godot on your path, run the following from the repository root. Exporting needs the matching Godot macOS export template.

```sh
godot --headless --import
godot --headless --script tests/content.gd
godot --headless --script tests/play.gd
mkdir -p build
godot --headless --export-release macOS build/Reformation.app
```

The preset produces an ad-hoc signed universal Mac build for local testing. This build is not notarized. Windows and Linux exports have not been tested.

### Reading

- [Erasmus, On Free Will](https://www.lastchristian.com/luther/vol-18/87-67-desid-erasmus-diatribe-or-treatise-on-the-free-will-of-man-against-luther/) discusses the child and the apple, the commands of Moses and the brothers Jacob and Esau.
- Luther answers on [necessity and willingness](https://www.ccel.org/ccel/luther/bondage.ix.xvii.html), [the commands of Moses](https://www.ccel.org/ccel/luther/bondage.xi.xviii.html) and [Jacob and Esau](https://ccel.org/ccel/luther/bondage/bondage.xii.xxiv.html).
- The [Stanford Encyclopedia of Philosophy](https://plato.stanford.edu/entries/luther/) provides historical context. The [Godot Engine license](https://godotengine.org/license/) covers the engine.

## Character studies

Open **Preview.html** in a WebGL 2 browser. It works offline. Select a character or name to isolate it, drag to rotate, scroll to zoom, and choose Portrait for a close-up. Escape restores the lineup.

The five GLBs in `models/` are standalone, Y-up, in meters, with the soles at ground level. These are stylized interpretations in fixed poses. The figures have separate mesh parts and solid-color materials. They have no rigs or animation. The plinths, outlines, and studio lighting belong to the preview.

### Regenerate the character studies

With Node 18 or newer, run the following in this folder.

```sh
npm ci --ignore-scripts
node figures.mjs
```

The generator builds each figure with Sculta 0.4.7, checks the exported part counts and topology, then writes the GLBs and embeds them in Preview.html using viewer.template. The two PNGs are stills from the viewer and are separate from this step.
