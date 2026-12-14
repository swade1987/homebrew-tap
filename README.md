homebrew-tap
============

Homebrew formulae for swade1987's tools:

- [whatsapp-mcp](https://github.com/swade1987/whatsapp-mcp), an MCP server for macOS that reads your WhatsApp chats and places reply drafts for you to send yourself.
- [agenc](https://github.com/swade1987/agenc), which runs Claude Code agents as missions in tmux or in [Rex](https://www.superlogical.com/rex), so you can follow them from the Rex iPhone app. It is a fork of [mieubrisse/agenc](https://github.com/mieubrisse/agenc).

whatsapp-mcp is an independent project. It is not affiliated with, endorsed by, or sponsored by WhatsApp or Meta.

Install
-------

```sh
brew install swade1987/tap/whatsapp-mcp
brew install swade1987/tap/agenc
```

Use the fully qualified name. Homebrew adds the tap and trusts only the formula you name. Then:

- whatsapp-mcp: run `whatsapp-mcp setup` and follow the [installation guide](https://github.com/swade1987/whatsapp-mcp/blob/main/docs/installation.md).
- agenc: follow the [quickstart](https://github.com/swade1987/agenc#quickstart). Coming from upstream's `mieubrisse/agenc` tap? The same quickstart covers switching.

What's in the tap
-----------------

| Formula | Installs |
|---|---|
| `whatsapp-mcp` | `whatsapp-mcp` in Homebrew's `bin`, and the `whatsapp-mcp-backup` launcher in the formula's `libexec`. Builds from the release source on your Mac and pulls in `ffmpeg` and `whisper.cpp` for voice-note transcription. |
| `agenc` | `agenc` in Homebrew's `bin`. Builds from the release source on your Mac and pulls in `gh`, `fzf` and `tmux`. |

How the formulae stay current
-----------------------------

`.github/workflows/bump.yml` runs daily, once per formula. When a project publishes a new release, it points that formula at the new source tarball, installs and tests it, and only then opens a pull request, which merges itself once its checks pass. `.github/workflows/tests.yml` runs `brew audit --strict --online`, a source build and `brew test` for every formula on every pull request.

License
-------

The tap's own files, its formulae and workflows, are released under the [BSD 2-Clause License](LICENSE), the license Homebrew's own core tap uses. The software each formula installs keeps its own license: whatsapp-mcp is MIT and agenc is AGPL-3.0.
