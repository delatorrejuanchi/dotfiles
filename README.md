# Dotfiles

Personal configuration deployed from Git with
[Dotfleet](https://github.com/delatorrejuanchi/dotfleet).

## Set up

You need Bash 5.1 or newer as your default shell, Git 2.38 or newer,
a C toolchain and [mise](https://mise.jdx.dev/installing-mise.html).

1. [Activate mise](https://mise.jdx.dev/cli/activate.html) in your current
   shell. Clone this repository, `cd` into it and run `mise install`.

2. Run `dotfleet plan` to preview the changes. If it reports
   [conflicts](https://github.com/delatorrejuanchi/dotfleet/blob/main/docs/usage.md#resolving-conflicts),
   run it again with your choices.

3. Run `dotfleet deploy` with the same options. Check that `dotfleet status`
   reports `clean`.

Open a new terminal to load the shell configuration.

Install and authenticate Codex, Claude Code and Antigravity CLI separately.

## Make changes

Git signs commits by default. Provide the SSH key matching
`~/.ssh/id_ed25519.pub` or override signing in `~/.gitconfig.local`.

Edit the files in the checkout, run `dotfleet check` and commit your
changes. Preview and deploy the new commit with Dotfleet.

If you changed the [tool list](.config/mise/config.toml), run `mise install`
from your home directory on each affected machine. To upgrade the installed
tools, including Dotfleet, run `mise upgrade --global`.

## License

Licensed under the [BSD Zero Clause License](LICENSE).
