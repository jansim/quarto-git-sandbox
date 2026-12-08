# quarto-git-sandbox

[![test](https://github.com/jansim/quarto-git-sandbox/actions/workflows/test.yml/badge.svg)](https://github.com/jansim/quarto-git-sandbox/actions/workflows/test.yml)

**[Documentation and live examples →](https://jansim.github.io/quarto-git-sandbox/)**

> [!NOTE]
> This repository is a separately developed fork of
> [ryjohnson09/quarto-git-sandbox](https://github.com/ryjohnson09/quarto-git-sandbox),
> created by [Ryan Johnson (@ryjohnson09)](https://github.com/ryjohnson09).
> Please report problems with this version
> [here](https://github.com/jansim/quarto-git-sandbox/issues), not on the
> original repository.

Interactive Git exercises for Quarto. A ` ```git-sandbox ` block becomes a
**real Git repository running in the reader's browser**: readers type real
`git` commands and watch the files, staging area, diff and commit graph
update. Nothing is installed or uploaded; a reload starts over.

- **Tasks** that tick themselves, written as conditions in YAML (`when: merged report into main`)
- **Seeds** that start a lesson mid-story: diverged branches, merge conflicts
- **A mock remote** to push to, fetch and pull from, with realistic rejected pushes
- **Two computers** sharing one remote, to show where a colleague's commits come from
- **A commit tree** drawn and animated as the history changes
- **reveal.js** support, including commands that type themselves as you step through a slide

## Install

```bash
quarto add jansim/quarto-git-sandbox
```

```yaml
---
title: "Version control with Git"
format: html
filters:
  - git-sandbox
---
```

Requires Quarto 1.4 or later, and `html` or `revealjs` output.

## Example

````markdown
```git-sandbox
title: Your first commit
prompt: "~/sales-analysis $"
hints: [git init, git add ., 'git commit -m "First commit"']
tasks:
  - text: Turn the folder into a repository
    when: repo
  - text: Commit a file
    when: commits >= 1
```
````

## Documentation

The [documentation](https://jansim.github.io/quarto-git-sandbox/) is a
Quarto book built with the extension itself, with a live example and its
source for every feature:

- [Get started](https://jansim.github.io/quarto-git-sandbox/): install, every option, two examples
- [Setting the scene](https://jansim.github.io/quarto-git-sandbox/scene.html): `seed`, `intro`, `hints`, `prompt`
- [Tasks and conditions](https://jansim.github.io/quarto-git-sandbox/tasks.html): the `when:` language and `js:`
- [Remotes](https://jansim.github.io/quarto-git-sandbox/remotes.html): push, pull, clone, two computers
- [Layout](https://jansim.github.io/quarto-git-sandbox/layout.html): commit tree, panels, shared repositories
- [reveal.js slides](https://jansim.github.io/quarto-git-sandbox/slides.html): boxes on slides and scripted demos
- [Reference](https://jansim.github.io/quarto-git-sandbox/reference.html): supported commands, limits, use without Quarto

Its source is in [`docs/`](docs/). `example-embed.html` shows a box on a
plain HTML page, without Quarto.

## Development

```bash
npm install          # dev dependencies only; the extension itself needs none
./tests/run.sh       # all test suites (needs quarto on PATH)
./docs/build.sh      # render the documentation to docs/_site/
./build.sh           # only to re-bundle isomorphic-git
```

The scripts in `_extensions/git-sandbox/resources/` are the source: edit
them directly, there is nothing to rebuild. See `CONTRIBUTING.md`.

## Credits

quarto-git-sandbox was created by
[Ryan Johnson (@ryjohnson09)](https://github.com/ryjohnson09). The original
repository is
[ryjohnson09/quarto-git-sandbox](https://github.com/ryjohnson09/quarto-git-sandbox);
this fork is developed separately from it.

## Licence

MIT; see `LICENSE`. Bundled third-party software
([isomorphic-git](https://isomorphic-git.org) and
[buffer](https://github.com/feross/buffer), both MIT) is listed in
`THIRD_PARTY_NOTICES.md`.
