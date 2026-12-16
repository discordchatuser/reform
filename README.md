# Reformation

## Chapter I · Who takes the first step?

Enter a Renaissance print shop as Martin Luther. Interpret a passage, answer Erasmus and explain his objection before sending each page to press. The chapter explores grace, human ability and election. The meeting is fictional. The dialogue paraphrases a controversy conducted in print in 1524–25.

![Luther and Erasmus in the print shop](Chapter.png)

The chapter loops a vocal-free arrangement of [A Mighty Fortress Is Our God](game/fortress.ogg) for synthesized flute, organ and plucked strings. The tune and harmonies follow the public-domain [Open Hymnal score](https://openhymnal.org/Lyrics/A_Mighty_Fortress_Is_Our_God-Ein_Feste_Burg_Isorhythmic.html).

### Play offline

Open the root project.godot in Godot 4.5.1 and press F5. The five character models are already included. Node is only needed to regenerate the gallery.

- Click a response or use the number keys. Use Tab and Enter to move and select.
- Read at your own pace. Use the page buttons or ← and → to turn pages. Each round shows the Bible passage first, then Erasmus and Luther side by side.
- Choose **Reading room** or press N during a question to reread the sources. Escape returns you to the question. While typing, use the button to keep your draft.
- **Read aloud** uses a local English voice when available. The hymn softens during speech and returns when you pause, stop, turn the page or finish listening.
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

After exporting, run `sh tests/check.sh godot macOS` to check gameplay, signing, music and narration. You may hear a short sample if your Mac has an English voice.

### Reading room sources

Each round starts with the [World English Bible, Protestant edition](https://ebible.org/engwebp/). The numbered verses come from the publisher’s [verse-by-verse text](https://ebible.org/Scriptures/engwebp_vpl.zip). The game supplies its own English translations of Erasmus from the [Basel 1524 Latin edition](https://www.e-rara.ch/download/pdf/288268.pdf). Page numbers refer to the PDF. The Luther excerpts follow the English edition at the Christian Classics Ethereal Library (CCEL). Ellipses mark shortened selections.

| Theme | Scripture | Erasmus, *On the Freedom of the Will* | Luther, *The Bondage of the Will* |
| --- | --- | --- | --- |
| Grace | [Philippians 2:12–13](https://ebible.org/engwebp/PHP02.htm) | [The child and the apple, p. 88](https://www.e-rara.ch/download/pdf/288268.pdf#page=88) | [§ XXV](https://www.ccel.org/ccel/luther/bondage.ix.xvii.html) |
| Ability | [Deuteronomy 30:15–20](https://ebible.org/engwebp/DEU30.htm) | [The fork in the road, p. 33](https://www.e-rara.ch/download/pdf/288268.pdf#page=33) | [§ LVIII](https://www.ccel.org/ccel/luther/bondage.xi.xviii.html) |
| Election | [Genesis 25:23](https://ebible.org/engwebp/GEN25.htm) and [Romans 9:10–16](https://ebible.org/engwebp/ROM09.htm) | [Jacob and Esau, p. 55](https://www.e-rara.ch/download/pdf/288268.pdf#page=55) | [§ XCIX](https://ccel.org/ccel/luther/bondage/bondage.xii.xxiv.html) |

The [Stanford Encyclopedia of Philosophy](https://plato.stanford.edu/entries/luther/) provides historical context. The [Godot Engine license](https://godotengine.org/license/) covers the engine.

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
