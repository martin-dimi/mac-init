# My beloved Mac setup
> [!Note]
> Don't talk to me if this doesn't work 🙏

## What's in here
* `rex` - terminal. ctrl+h/j/k/l moves between panes and nvim splits, cmd+o makes the focused pane bigger
* `nvim` - editor
* `zsh` + `starship.toml` - shell and prompt
* `aerospace` - window manager
* `claude` + `opencode` - AI stuff

## Install
```bash
mkdir -p ~/Projects && cd ~/Projects
git clone git@github.com:martin-dimi/agents.git # private, optional
git clone git@github.com:martin-dimi/mac-init.git
./mac-init/install.sh
```
It symlinks everything into `~/.config`, including `agents` if it's cloned next to this repo.

Then install [Rex](https://www.superlogical.com/rex/docs/installation) and fill in `~/.config/zsh/secrets.sh`.

## Screenshots
![Screenshot 2](./assets/screenshot-2.png)
![Screenshot 3](./assets/screenshot-3.png)
