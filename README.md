# quarto-revealjs-letterbox [![deploy](https://github.com/royfrancis/quarto-revealjs-letterbox/actions/workflows/main.yml/badge.svg)](https://github.com/royfrancis/quarto-revealjs-letterbox/actions/workflows/main.yml)

A Quarto extension to add a letterbox style to RevealJS presentations

![](preview.webp)

## Features

- Slides with a border and a shadow on a grey background, in the style of xaringan
- Scales to fit the browser window
- One or two logos at the top of the slides, with optional links
- Optional second image for each logo on slides with a dark background color
- Logos can be hidden on chosen slides
- Backgrounds with a color, gradient, image, video or web page fill the whole slide
- Images that fill the left or right half of a slide
- Prints to PDF with one slide per page

## Install

- Requires Quarto >= 1.6.0
- To start a new presentation from the example, run in the terminal:

```bash
quarto use template royfrancis/quarto-revealjs-letterbox@develop
```

- To add the extension to an existing Quarto project, run in the root of the project:

```bash
quarto add royfrancis/quarto-revealjs-letterbox@develop
```

Both install the extension in the `_extensions` folder.

## Usage

Set the format in the YAML metadata of the presentation:

```yaml
format: letterbox-revealjs
```

Add logos to the top of the slides:

```yaml
format:
  letterbox-revealjs:
    logo-left:
      path: logo-left.png
      alt: Left logo
      url: https://example.com
    logo-right:
      path: logo-right.svg
      alt: Right logo
```

For more examples, see the [documentation](https://royfrancis.github.io/quarto-revealjs-letterbox/usage.html), the [example presentation](https://royfrancis.github.io/quarto-revealjs-letterbox/template.html) and the [long demo](https://royfrancis.github.io/quarto-revealjs-letterbox/demo.html).

## Options

The letterbox format takes all options of the Quarto `revealjs` format. In addition, `logo-left` and `logo-right` add logos, and take these options:

| Option | Default | Description |
|---|---|---|
| `path` | none | Path of the logo image, relative to the document |
| `path-dark` | none | Path of the image to show instead on slides with a dark background color |
| `alt` | `Logo` | Alt text of the image |
| `height` | `24px` | Height of the logo as a CSS length. A number without a unit is in pixels |
| `url` | none | Link that opens when the logo is clicked |
| `padding-top` | `8px` | Space above the logo as a CSS length. A number without a unit is in pixels |
| `padding-left` | computed | Space to the left of the logo, for `logo-left`. Computed from the top padding |
| `padding-right` | computed | Space to the right of the logo, for `logo-right`. Computed from the top padding |

Set `logo-left` or `logo-right` to a path to use the defaults for the rest. Paths that start with `/` are read from the root of the project.

Example with all options:

```yaml
format:
  letterbox-revealjs:
    logo-left:
      path: logo-left.png
      path-dark: logo-left-dark.png
      alt: Left logo
      height: 30px
      url: https://example.com
      padding-top: 5px
      padding-left: 6px
    logo-right:
      path: logo-right.svg
      path-dark: logo-right-dark.svg
      alt: Right logo
      height: 28
      url: https://example.com
      padding-top: 5px
      padding-right: 6px
```

### Hide logos

Add `header-logos=false` to a slide to hide both logos on it:

```markdown
## Slide without logos {header-logos=false}
```

For the title slide, use `title-slide-attributes` in the YAML metadata:

```yaml
title-slide-attributes:
  data-header-logos: "false"
```

### Images on half a slide

Images with the class `.image-left` or `.image-right` fill half of the slide.

## Limitations

- On narrow screens, such as phones, RevealJS shows the slides as a scrolling page. The letterbox and the logos are not shown there.
- The logo for dark backgrounds follows the background color of the slide, not background images, gradients or dark themes.
- Logos taller than about 30px extend into the slide content.
- With a `width` and `height` in percent, the border can run a few pixels off the window.

## Acknowledgements

- [EmilHvitfeldt/quarto-revealjs-letterbox](https://github.com/EmilHvitfeldt/quarto-revealjs-letterbox), which this extension is based on
- [Charlotte](https://twitter.com/charliejhadley), whose [work](https://www.visibledata.co.uk/posts/2022-08-04_how-i-learned-to-stop-replicating-everything-from-xaringan-and-love-quarto/) the original extension builds on
- [xaringan](https://slides.yihui.org/xaringan/) for the letterbox style
- [Quarto](https://quarto.org/) for the publishing framework

---

2027 • Roy Francis
