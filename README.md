# wikidoc

One plain, wiki-like stylesheet shared by documentation sites. Change it here and every site that links to it changes too.

**Every part, shown live: https://andimon.github.io/wikidoc/**

| Desktop | Phone |
| --- | --- |
| <img src="screenshots/desktop.png" alt="The style guide on a desktop: top bar, contents, code, boxes and a table" width="560"> | <img src="screenshots/phone.png" alt="The same page on a phone, with the related articles above the text" width="220"> |

## Features

- One CSS file: no build step, JavaScript, web fonts or dependencies.
- Colours, fonts and page width are variables, set once at the top of [wiki.css](wiki.css).
- Top bar, contents, related articles, code, note boxes, tables and a phone layout.
- Styles only the page's own parts, so component examples shown in a page keep their own look.

## Getting started

Link to the stylesheet and give the body the `wiki` class:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>My project</title>
  <link rel="stylesheet" href="https://andimon.github.io/wikidoc/wiki.css">
</head>
<body class="wiki">
<div class="topbar"><a href="./" class="brand">My project</a><nav><a href="#usage">Usage</a></nav></div>
<main class="doc">
  <h1>My project</h1>
  <p class="sub">From the My project documentation</p>
  <h2 id="usage"><span class="num">1</span> Usage</h2>
  <p>Text goes here.</p>
</main>
<footer class="foot">Footer text.</footer>
</body>
</html>
```

## Changing the style

1. Edit [wiki.css](wiki.css). For a colour, font or the page width, change its variable at the top.
2. Open `index.html` in a browser and check every part, also in a narrow window.
3. If the look changed, retake the screenshots with `screenshots/take.sh` (needs Firefox).
4. Push to `main`. GitHub Pages publishes it, and every site picks it up without being rebuilt. Browsers may keep the old file for about 10 minutes.

A push reaches every site at once, so do not rename or remove a class that a site still uses.

### Variables

| Variable | Default | Used for |
| --- | --- | --- |
| `--wiki-page` | `#f6f9fc` | Background behind the document |
| `--wiki-paper`, `--wiki-paper-border` | `#fff`, `#ccc` | The document |
| `--wiki-text`, `--wiki-muted` | `#222`, `#54595d` | Text; subtitle, numbers, file names and footer |
| `--wiki-link` | `#07b` | Links |
| `--wiki-bar`, `--wiki-bar-line` | `#333`, `#08c` | Top bar and the line under it |
| `--wiki-bar-text`, `--wiki-bar-link` | `#fff`, `#9cf` | Name and links in the top bar |
| `--wiki-border` | `#a2a9b1` | Lines under headings, panels and tables |
| `--wiki-panel` | `#f8f9fa` | Contents and related articles |
| `--wiki-table-head` | `#eaecf0` | Table headings |
| `--wiki-code`, `--wiki-code-border` | `#ebf1f5`, `#bcd` | Code |
| `--wiki-note`, `--wiki-note-border` | `#eef4fb`, `#2a6dc0` | Note box |
| `--wiki-tip`, `--wiki-tip-border` | `#eef8ee`, `#3a3` | Tip box |
| `--wiki-warning`, `--wiki-warning-border` | `#fdf3ee`, `#d54` | Warning box |
| `--wiki-sans` | DejaVu Sans, Noto Sans, Arial | Text |
| `--wiki-serif` | DejaVu Serif, Georgia | `h1` and `h2` |
| `--wiki-mono` | DejaVu Sans Mono | Code |
| `--wiki-width` | `62rem` | Widest the document gets |

To change one site only, set the variable in that site, after the link:

```html
<style>:root { --wiki-bar-line: #3a3; }</style>
```

### Parts

Headings, paragraphs, lists, `pre` and boxes must be direct children of `.doc`.

| Part | Markup |
| --- | --- |
| Page | `<body class="wiki">` |
| Top bar | `<div class="topbar"><a class="brand">Name</a><nav>links</nav></div>` |
| Document | `<main class="doc">` |
| Subtitle | `<p class="sub">`, after the `h1` |
| Section number | `<span class="num">1.2</span>`, in a heading or the contents |
| Contents | `<div class="toc"><strong>Contents</strong><ol>...</ol></div>`, with an `ol` inside an `li` for subsections |
| Related articles | `<div class="related"><strong>Related articles</strong><ul>...</ul></div>`, on the right |
| Code block | `<pre><code>...</code></pre>` |
| File name | `<p class="file">name</p>`, right before its code block |
| Note, tip, warning | `<div class="box note"><strong>Note:</strong> ...</div>`, or `tip`, or `warning` |
| Table | `<table class="wikitable">`, inside `<div class="scroll">` when it is wide |
| Footer | `<footer class="foot">`, after `.doc` |

Up to 720px wide, the document fills the screen and the related articles move above the text.

## Documentation

- [Live style guide](https://andimon.github.io/wikidoc/): every part on one page ([index.html](index.html)).

## Development

There is nothing to build or install:

```sh
git clone https://github.com/andimon/wikidoc.git
cd wikidoc
xdg-open index.html
```

GitHub Pages serves the `main` branch from its root folder.

## License

MIT, see [LICENSE](LICENSE).
