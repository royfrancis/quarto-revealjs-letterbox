---
title: Versions
format: html
toc: true
---

## v3.1.0

- 26-Dec-2026
- Added logos in the top corners with `logo-left` and `logo-right`
- Added `path-dark` for a second logo image on slides with a dark background color
- Added `header-logos=false` to hide the logos on a slide
- Added scaling of the slide and its border to fit the window
- Added printing to PDF with one slide per page
- Added a documentation website with a usage page and a long demo
- Moved the menu, slide number, footer, arrows, Quarto logo and chalkboard buttons onto the slide
- Fixed background videos and web pages that ended up on the wrong slide
- Fixed `background-gradient` and `background-opacity`
- Fixed the vertical centering of slides with a background
- Fixed background images without a size, which were repeated instead of filling the slide
- Fixed background images with parentheses or spaces in the file name
- Fixed the `background` shorthand and backgrounds on scrollable slides
- Fixed `background-size: contain` for background videos
- Fixed background web pages that took clicks and scrolling without `background-interactive`
- Fixed `auto-play-media: false` for background videos
- Fixed the size of `.image-left` and `.image-right`. The images are now cropped instead of stretched, and shown on top of the slide background
- Fixed the scroll view, which is now shown without the letterbox
- Updated the example presentation with new images and logos
- Requires Quarto 1.6.0 or later
