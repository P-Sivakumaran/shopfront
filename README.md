# shopfront

<p align="center"><img src="docs/images/before-after.png" alt="Gallia's README before and after shopfront: a wall of setup notes becomes a screenshot, badges, a pitch, an honest note and a feature list" width="820"></p>

<p>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-f0c448?style=flat-square&labelColor=100e0a" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/agent_skill-SKILL.md-f0c448?style=flat-square&labelColor=100e0a" alt="Agent skill">
</p>

Make every repo you own look like your best one. shopfront is an agent skill. It audits your repos, takes the house style from the README you're proudest of, and rewrites the rest to match. Every picture is a real capture, every badge has something behind it, and no personal data goes public.

> [!NOTE]
> shopfront opens one pull request per repo and never merges. You read each one first.

## What it does

- Audits every repo in a folder and ranks the READMEs worst first, by length, images, broken links, unbacked badges, license, CI, and uncommitted work.
- Writes down your flagship README's house style (section order, hero, badges, voice) as `HOUSE.md`, so every rewrite follows it.
- Picks the right picture for each repo type: a screenshot for apps, a terminal capture for CLIs, a chart of a real result for models.
- Captures pictures with demo data, then checks each one for names, emails, tokens and paths before it's committed.
- Checks every claim: it runs the quick start, adds a badge only if there's a file behind it, and drops features it can't find in the code.

Example output, with made-up repo names:

```text
$ skills/shopfront/scripts/audit.sh ~/Projects my-github-name
repo            readme  images  broken  badges  unbacked  license  ci  state
api-server      0       0       0       0       -         no       1   main
dashboard       111     0       0       0       -         no       0   feature/charts
job-tracker     234     0       1       0       -         no       1   main
cli-tool        36      0       0       0       -         no       0   main no-remote
```

## See it

- [Gallia's README pull request](https://github.com/P-Sivakumaran/gallia/pull/125): the before and after above.
- [`examples/still-HOUSE.md`](examples/still-HOUSE.md): the house style shopfront took from [still](https://github.com/P-Sivakumaran/still).

## Install

For Claude Code:

```sh
git clone https://github.com/P-Sivakumaran/shopfront.git
ln -s "$PWD/shopfront/skills/shopfront" ~/.claude/skills/shopfront
```

Then ask: "audit my repos and bring the READMEs up to the standard of my best one".

Other agents that read `SKILL.md` files can load `skills/shopfront/` the same way.

## How it differs

Most README skills improve one repo against a generic checklist. shopfront works across all your repos at once, takes its style from your own work, and won't commit a picture that hasn't been checked for personal data.

## License

[MIT](LICENSE).
