# AES256Afro Homebrew tap

```bash
brew tap aes256afro/tap
brew trust --cask aes256afro/tap/<cask>
brew install --cask <cask>
```

Homebrew loads casks from other taps only once you trust them, hence the middle line.

| Cask | App |
|---|---|
| `macvulcheck` | [MacVulCheck](https://github.com/AES256Afro/MacVulCheck): vulnerability, virus and malware check for one Mac, with a fix plan |
| `videokidnapper` | [VideoKidnapper](https://github.com/AES256Afro/VideoKidnapper): trim a video, add captions and stickers, export GIF, MP4 or MP3 (Apple Silicon and Intel builds) |
| `visualnetwork` | [VisualNetwork](https://github.com/AES256Afro/VisualNetwork): every device, open port and connection on your network, with plain-language explanations |

The "Bump casks" workflow checks every 6 hours (or when run by hand) for a newer GitHub release of each app, updates `version` and `sha256`, runs `brew style` and `brew audit` on the result and commits it. Run it at once after a release with `gh workflow run bump-casks.yml -R AES256Afro/homebrew-tap`.

## License

MIT. See [LICENSE](LICENSE). Each app keeps its own license, linked from its row above.
