# uv cheatsheet

[uv](https://docs.astral.sh/uv/) is a single fast tool that replaces `pip`,
`pipx`, `venv`, `pyenv` and `poetry`.

## How it works

- **Python versions:** uv downloads and manages its own Python builds. There's
  no need for system or Homebrew Python. The right version is fetched
  automatically when needed.
- **Projects:** a project is a folder with a `pyproject.toml` (the dependencies
  you declare) and a `uv.lock` (the exact resolved versions, which you commit).
  The project's virtualenv lives in `.venv/`, and uv creates and syncs it for
  you.
- **`uv run`:** runs a command inside the project's environment, syncing it
  first. You never need to activate the venv.
- **Tools:** CLI or GUI apps (e.g. `pygpsclient`, `ruff`) each get their own
  isolated environment, with their commands linked into `~/.local/bin`.
- **Cache:** packages are stored once in a global cache and hard-linked into
  environments, so installs are near-instant and use little disk space.

## Projects

```sh
uv init myproj              # new project (pyproject.toml, .python-version, main.py)
uv add pymavlink            # add a dependency (updates pyproject + lock + .venv)
uv add --dev pytest         # add a dev-only dependency
uv remove pymavlink         # remove a dependency
uv run main.py              # run a script in the project env
uv run pytest               # run any command in the project env
uv sync                     # make .venv match uv.lock (e.g. after git pull)
uv lock --upgrade           # upgrade all locked versions
uv tree                     # show the dependency tree
```

## Tools (apps you just run)

```sh
uv tool install pygpsclient   # install an app globally, isolated
uv tool list                  # list installed tools
uv tool upgrade --all         # upgrade every tool
uv tool uninstall pygpsclient
uvx mavproxy check .          # run a tool once without installing it
uv tool update-shell          # add ~/.local/bin to PATH (one-time)
```

## Python versions

```sh
uv python list                # available and installed versions
uv python install 3.13        # install a version
uv python pin 3.12            # set the project's version (.python-version)
uv run --python 3.12 script.py
```

## Single-file scripts

```sh
uv run script.py                       # run a standalone script
uv add --script script.py requests     # declare deps inline in the script
uv run --with rich script.py           # add a temporary dep for one run
```

## pip-style (when you need it)

```sh
uv venv                       # create .venv in the current folder
uv pip install -r requirements.txt
uv pip list
```

## Maintenance

```sh
uv self update                # update uv itself (if not installed via Homebrew)
uv cache clean                # free disk space
```

## Which one do I use?

| I want to… | Command |
| --- | --- |
| use a library in my code | `uv add <pkg>` |
| install an app or CLI | `uv tool install <pkg>` |
| try something once | `uvx <pkg>` |
| run my code | `uv run <file or cmd>` |
