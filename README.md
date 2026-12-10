homebrew-tap
============

Homebrew formulae for [whatsapp-mcp](https://github.com/swade1987/whatsapp-mcp), an MCP server for macOS that reads your WhatsApp chats and places reply drafts for you to send yourself.

whatsapp-mcp is an independent project. It is not affiliated with, endorsed by, or sponsored by WhatsApp or Meta.

Install
-------

```sh
brew install swade1987/tap/whatsapp-mcp
```

Use the fully qualified name. Homebrew adds the tap and trusts only this formula. Then run `whatsapp-mcp setup` and follow the [installation guide](https://github.com/swade1987/whatsapp-mcp/blob/main/docs/installation.md).

What's in the tap
-----------------

| Formula | Installs |
|---|---|
| `whatsapp-mcp` | `whatsapp-mcp` in Homebrew's `bin`, and the `whatsapp-mcp-backup` launcher in the formula's `libexec`. Builds from the release source on your Mac and pulls in `ffmpeg` and `whisper.cpp` for voice-note transcription. |

How the formula stays current
-----------------------------

`.github/workflows/bump.yml` runs daily. When whatsapp-mcp publishes a new release, it points the formula at the new source tarball, installs and tests it, and only then commits the change. `.github/workflows/tests.yml` runs `brew audit --strict --online`, a source build and `brew test` on every pull request.
