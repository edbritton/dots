# dotfiles

| APP       | MACOS | LINUX |
|-----------|:-----:|:-----:|
| bat       |  ✅   |  ✅   |
| cliamp    |  ✅   |  ✅   |
| git       |  ✅   |  ✅   |
| AutoRaise |  ✅   |  ❌   |
| skhd      |  ✅   |  ❌   |
| nvim      |  ✅   |  ✅   |
| omarchy   |  ❌   |  ✅   |
| opencode  |  ✅   |  ✅   |
| openscad  |  ✅   |  ✅   |
| zsh       |  ✅   |  ✅   |

Omakos
------

Personal macOS setup. Includes these dots, sets system preferences, and installs some packages.

`/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/edbritton/dots/HEAD/omakos.sh)"`


### Window management

Work in progress.

**macOS built-in window management bindings**:

- <kbd>fn + control + left/right</kbd> move current window
- <kbd>shift + fn + control + left/right</kbd> arrange two windows
- <kbd>shift + fn + control + option + left/right</kbd> arrange three windows
- <kbd>fn + control + f</kbd> fill screen (not fullscreen)
- <kbd>fn + control + c</kbd> centre window


After install, creating a file `/etc/pam.d/sudo_local` requires manual creation, because Apple doesn't trust us not to break things. Copying `/etc/pam.d/sudo_local.template` and removing the comment from its final line to enable Terminal TouchID.

```bash
brew bundle --file=~/.brews
```
