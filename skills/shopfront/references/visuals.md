# Picking and capturing the picture

Every picture comes from running the repo. Save each one to `docs/images/` with a short lowercase name, and give it alt text that says what it shows.

| Repo type | Picture | How |
|---|---|---|
| Web app, PWA, site | Screenshot of the main screen with demo data | Start the dev server, then capture it with Playwright (`browser_take_screenshot`) at 1280×800. Use a seed or demo mode, never your own account. |
| Desktop app | Window screenshot | `screencapture -l <windowid> -o file.png` on macOS, after starting the app in demo mode. |
| Terminal app (TUI) | One frame, or a short GIF | Use `vhs` with a `.tape` file checked into `docs/`, so anyone can make it again. If you have no `vhs`, run it in a fixed-size terminal and capture that window. |
| CLI | Terminal capture of one real command and its output | `vhs`. Otherwise run the command and put its output in a code block, which is honest and needs no image. |
| Model, analysis, research | One chart of a real result | Make it with the repo's own code and data, such as a calibration plot or a backtest curve. Put the script that made it in `docs/` and say in the caption what data it used. |
| Library | A short code example, plus its output | Run it. A diagram helps only if the library has several parts that work together. |
| Plugin (audio, editor) | Screenshot of the plugin UI in its standalone host | Use the standalone build. |
| Notes, papers, docs-only | No image | A clear table of contents is enough. |

## Banner

Add a hero banner only if the repo has a logo or mark of its own. Otherwise the main screenshot is the hero. Never make a logo for the user without asking.

## Privacy check, before each commit

Open the image. Look for:
- names and avatars,
- emails, phone numbers and account ids,
- home paths with a username,
- API keys, tokens and session ids,
- real messages, job applications and money,
- browser tabs and bookmarks,
- notifications.

If any is there, capture it again with demo data, or crop it out. Blurring is the last resort: it can sometimes be undone, so crop when you can.

## Size

Keep each PNG under about 500 KB: run `pngquant` or `oxipng` if you have them. Keep each GIF under about 3 MB and 15 seconds.
