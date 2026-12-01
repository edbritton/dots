| APP       | MACOS              | LINUX              |
|-----------|:------------------:|:------------------:|
| bat       | :white_check_mark: | :white_check_mark: |
| cliamp    | :white_check_mark: | :white_check_mark: |
| git       | :white_check_mark: | :white_check_mark: |
| AutoRaise | :white_check_mark: |        :x:         |
| skhd      | :white_check_mark: |        :x:         |
| nvim      | :white_check_mark: | :white_check_mark: |
| omarchy   |        :x:         | :white_check_mark: |
| opencode  | :white_check_mark: | :white_check_mark: |
| openscad  | :white_check_mark: | :white_check_mark: |
| zsh       | :white_check_mark: | :white_check_mark: |

NB: zsh configs live in macOS directory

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
