# Ubuntu dotfiles

Run these commands from the repository root. Install the tools you use from Ubuntu's repositories:

```bash
sudo apt install bash-completion curl direnv ffmpeg git git-lfs gnupg ruby tmux uuid-runtime
```

NetworkManager's `nmcli` supplies Wi-Fi status. If your Ubuntu installation uses NetworkManager, it comes from the `network-manager` package. The UUID helper uses `wl-clipboard` on Wayland or `xclip` on X11 when available. It prints the UUID in a terminal without a clipboard provider. Memory and battery status read Linux's `/proc` and `/sys` directly.

## Bash and tmux

Add the Bash configuration to the end of your existing `~/.bashrc` and link the helpers, prompt, and tmux config. Resolve any existing files at the link destinations first.

```bash
ubuntu_dotfiles="$(cd linux_files && pwd)"
printf '\nsource %q\n' "$ubuntu_dotfiles/bashrc" >> "$HOME/.bashrc"

for config in prompt git-completion.bash sniff.txt tmux.conf current_wifi_conn free_memory battery_info; do
    ln -s "$ubuntu_dotfiles/$config" "$HOME/.$config"
done
```

Open a new Bash terminal. Ubuntu's default `~/.profile` already loads `~/.bashrc` for Bash login shells. If you have a custom `~/.bash_profile`, have it source `~/.bashrc` as well. Reload an existing tmux server with `tmux source-file ~/.tmux.conf`.

An existing `~/.private_vars` can be loaded at startup. Keep machine-specific values in that local file. If you use asdf, Cargo, or Heroku, install those tools separately. Java uses your existing `JAVA_HOME` or the JDK selected by `javac`.

## Other configurations and scripts

- `dollar_updates` uses Ruby and the same `fixer_api_client` gem and service setup as the original.
- Link `nvim/` to `~/.config/nvim` to use the editor configuration. It uses Neovim 0.11 or later and vim-plug. Run `:PlugInstall` after installing vim-plug. The configured plugins and language servers can require additional tools such as Node.js, Yarn, a compiler, or a JDK.
- The optional Git configuration uses `delta`, Git LFS, and GPG commit signing. Set your identity and signing key before using it.
- `inputrc`, `irbrc`, `gemrc`, `npmrc`, `asdfrc`, and `rubocop.yml` can be installed under their usual dotfile names. For Universal Ctags, put `ctags` under `~/.ctags.d/` with a `.ctags` extension.
