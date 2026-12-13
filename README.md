# research.sty

My house style for research agents: shared skills every agent I run reads, in
any project, whatever orchestrates it. They cover how agents keep notes, plot,
write math and LaTeX, write and check code, stay on the research idea, write
commits and PR comments, and build project pages.

Inspired by [njwfish](https://github.com/njwfish)'s
[nics-agent-notebooks](https://github.com/mims-harvard/nics-agent-notebooks).

## Install

On any machine, a cluster included:

```sh
git clone https://github.com/eddykang06/research.sty ~/research.sty && ~/research.sty/install
```

On Windows, in PowerShell:

```powershell
git clone https://github.com/eddykang06/research.sty $HOME\research.sty; & $HOME\research.sty\install.ps1
```

This links each skill into `~/.claude/skills` (Claude Code) and
`~/.agents/skills` (Codex). Start a new agent session to load them.

To update, run `git -C ~/research.sty pull`. The links point at the checkout,
so edits apply at once. Rerun `install` only when a skill is added or removed.
It links new skills, drops links to removed ones and leaves anything else in
those folders alone.

## Layout

```
skills/<name>/
  SKILL.md       the skill
  ...            any files it uses (style files, references), kept beside it
```

Each skill is self-contained, since an agent sees only its linked folder. A
file two skills share lives in one of them and the other refers to it by a
relative path, such as `../latex/research.sty`.
