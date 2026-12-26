# letterbox

Quarto format extension that adds a letterbox style to RevealJS presentations.

## Files

- `_extension.yml`: Quarto extension metadata and format.
- `letterbox.scss`: Slide border, backgrounds, logos, controls and print styles.
- `theme.html`: Script that moves the backgrounds into the slides, and fits the slide and the controls to the window.
- `logos.lua`: Filter that adds the logos from `logo-left` and `logo-right`.

## CSS classes

- `image-left`, `image-right`: Image that fills the left or right half of a slide.
- `background-color-div`, `background-gradient-div`, `background-image-div`, `background-video-div`, `background-iframe-div`: Slide backgrounds.
- `letterbox-filled`: Slides with a background or a half image, set by `theme.html`.
- `letterbox-scroll`: Content of scrollable slides with a background or a half image, set by `theme.html`.
- `quarto-revealjs-letterbox-logos`: Container of the logos.
- `quarto-revealjs-letterbox-logo`: Each logo.
- `quarto-revealjs-letterbox-logo-left`, `quarto-revealjs-letterbox-logo-right`: The left and right logo.
- `quarto-revealjs-letterbox-logo-light`, `quarto-revealjs-letterbox-logo-dark`: The two images of a logo with `path-dark`.
- `quarto-revealjs-letterbox-logos-on-dark`: Added to the container on slides with a dark background color.
- `quarto-revealjs-letterbox-logos-hidden`: Added to the container on slides with `header-logos=false`.
