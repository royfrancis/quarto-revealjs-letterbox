-- Adds up to two logos (left/right) to the top of the slides.
-- Options, under logo-left and logo-right: path, alt, height, url, padding-top
-- and padding-left (padding-right for logo-right). A bare value is the path.

local default_height = "24px"

local function get(meta, key)
  local value = meta[key]
  if value == nil or pandoc.utils.type(value) == "boolean" then return nil end
  local s = pandoc.utils.stringify(value)
  if s == "" then return nil end
  return s
end

-- Pandoc reads metadata as text, with typographic dashes, dots and quotes. This
-- returns a value as it was typed, for paths, links and CSS.
local typed = { ["\u{2013}"] = "--", ["\u{2014}"] = "---", ["\u{2026}"] = "...", ["\u{2019}"] = "'" }

local function get_raw(meta, key)
  local value = meta[key]
  if pandoc.utils.type(value) ~= "Inlines" then return get(meta, key) end
  value = value:walk({
    Str = function(el)
      return pandoc.Str((el.text:gsub(utf8.charpattern, typed)))
    end,
    Quoted = function(el)
      local mark = el.quotetype == "SingleQuote" and "'" or '"'
      return pandoc.Inlines({ pandoc.Str(mark) }) .. el.content .. { pandoc.Str(mark) }
    end
  })
  return get({ value = value }, "value")
end

-- CSS length; a bare number is pixels
local function length(value)
  if value ~= nil and value:match("^-?%d+%.?%d*$") then return value .. "px" end
  return value
end

local function escape(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function logo_html(meta, side)
  local logo = meta["logo-" .. side]
  -- false turns off a logo that is set for the whole project
  if logo == nil or pandoc.utils.type(logo) == "boolean" then return "" end
  if pandoc.utils.type(logo) ~= "table" then logo = { path = logo } end

  local src = get_raw(logo, "path")
  if src == nil then return "" end

  local alt = get(logo, "alt") or "Logo"
  local height = length(get_raw(logo, "height") or default_height)
  local url = get_raw(logo, "url")

  -- unset paddings fall back to the CSS defaults (see letterbox.scss)
  local top = length(get_raw(logo, "padding-top"))
  local inner = length(get_raw(logo, "padding-" .. side))
  local style = ""
  if top ~= nil then style = style .. "--logo-top: " .. top .. ";" end
  if inner ~= nil then style = style .. "--logo-side: " .. inner .. ";" end
  local style_attr = style == "" and "" or string.format(' style="%s"', escape(style))

  local img = string.format('<img src="%s" alt="%s" style="height: %s;">', escape(src), escape(alt), escape(height))
  if url == nil then
    return string.format('<span class="quarto-revealjs-letterbox-logo quarto-revealjs-letterbox-logo-%s"%s>%s</span>', side, style_attr, img)
  end
  return string.format(
    '<a class="quarto-revealjs-letterbox-logo quarto-revealjs-letterbox-logo-%s"%s href="%s" target="_blank" rel="noopener">%s</a>',
    side, style_attr, escape(url), img)
end

function Meta(meta)
  local left = logo_html(meta, "left")
  local right = logo_html(meta, "right")
  if left == "" and right == "" then return nil end

  -- include-after-body files (theme.html) are emitted before this text, so
  -- the script that moves the logos into .slides has to travel with the div
  quarto.doc.include_text("after-body",
    '<div class="quarto-revealjs-letterbox-logos">' .. left .. right .. '</div>\n' ..
    '<script>\n' ..
    'logos_div = document.querySelector(".quarto-revealjs-letterbox-logos");\n' ..
    'if (logos_div !== null) {\n' ..
    '  // slide size from the width and height reveal uses (default, set, or % of the window)\n' ..
    '  const setAspect = () => {\n' ..
    '    const size = Reveal.getComputedSlideSize();\n' ..
    '    logos_div.style.setProperty("--logo-aspect", size.height / size.width);\n' ..
    '  };\n' ..
    '  setAspect();\n' ..
    '  Reveal.on("resize", setAspect);\n' ..
    '  document.querySelector(".slides").prepend(logos_div);\n' ..
    '  // print: repeat the logos on every page\n' ..
    '  Reveal.on("pdf-ready", () => {\n' ..
    '    document.querySelectorAll(".pdf-page").forEach(page => page.appendChild(logos_div.cloneNode(true)));\n' ..
    '  });\n' ..
    '  // space that logo-right takes, for the slide number next to it. The logo has no\n' ..
    '  // size until the image is loaded, and in print only the copies are shown.\n' ..
    '  const setLogoRight = () => {\n' ..
    '    const logo = Array.from(document.querySelectorAll(".quarto-revealjs-letterbox-logo-right")).find(x => x.offsetWidth > 0);\n' ..
    '    if (!logo) return;\n' ..
    '    const space = logo.offsetWidth + parseFloat(getComputedStyle(logo).marginRight);\n' ..
    '    document.documentElement.style.setProperty("--letterbox-logo-right", space + "px");\n' ..
    '  };\n' ..
    '  setLogoRight();\n' ..
    '  logos_div.querySelectorAll("img").forEach(x => x.addEventListener("load", setLogoRight));\n' ..
    '  Reveal.on("resize", setLogoRight);\n' ..
    '  Reveal.on("pdf-ready", setLogoRight);\n' ..
    '}\n' ..
    '</script>')
end
