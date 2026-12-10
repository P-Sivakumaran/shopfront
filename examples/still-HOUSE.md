# HOUSE.md: taken from still

This is the house style taken from the README of [still](https://github.com/P-Sivakumaran/still), following step 1 of the skill. Every README in the rollout followed it.

## Section order

| # | Section | Every repo? | What it holds |
|---|---|---|---|
| 1 | Hero | yes | A centered picture of the real thing, about 640 to 820 wide |
| 2 | Badges | yes | One centered row in `flat-square`, each backed by a file or a fact |
| 3 | Pitch | yes | One sentence: what it is and where it runs |
| 4 | Callout | when there is a risk | `> [!WARNING]` for anything that can cost money or an account. `> [!NOTE]` for an honest limit |
| 5 | What it does | yes | A bullet list of plain sentences, followed by one line on what it doesn't do |
| 6 | Try it | yes | What you need, then the fewest commands that show it working, then what you'll see |
| 7 | Install | some | Only when installing differs from trying it |
| 8 | Keys or commands | some | A two-column table: key or command, then what it does |
| 9 | Documentation | when there are docs | A two-column table: page, then "Read it to …" |
| 10 | Privacy | some | One line, and a link to the document that has the full picture |
| 11 | Contributing | public repos | One line, and a link |
| 12 | License | yes | The license, then a credits line: "X is built on A, B and C" |

## Hero and badges

- Hero: `<p align="center"><img src="docs/images/…" alt="what it shows" width="…"></p>`. The alt text says what the picture shows, not what the product is.
- Badges: `style=flat-square`, with the label in the repo's darkest color and the value in its accent. still uses ink `#100e0a` and light `#f0c448`. Other repos use their own two colors.
- A license badge needs a LICENSE file. On a public repo, a CI badge can use shields.io. On a private repo, use GitHub's own `…/actions/workflows/ci.yml/badge.svg`, because shields.io can't see private repos.

## Voice

- Short sentences. Talk to the reader as "you". No exclamation marks, no "simply", no "powerful".
- Each feature says what happens, not what the code is: "Search across every chat, or inside one."
- Say what it doesn't do: "It doesn't do calls, stories, or typing indicators."
- Say the risk plainly, near the top: "Don't link an account you can't afford to lose."
- Two lines from still that show the voice:
  - "That opens made-up chats and connects to nothing."
  - "Pin, mute, archive, and drafts, which stay on your Mac."

## Not copied from still

still's name, its pixel mark, its amber colors, and its support-link comments are still's own. Other repos keep their own name and accent.
