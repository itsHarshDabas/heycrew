Lead a crew of coding agents on your own PC from your phone. You send an idea, approve the plan and watch it get built. The [README](https://github.com/itsHarshDabas/heycrew#readme) says how it works and what the hub can see.

### On your phone

Open `heycrew.apk` on an Android phone. Android asks once if your browser may install apps. On any other phone, use HeyCrew in the browser.

### On your PC

You need [HeyAgent](https://github.com/itsHarshDabas/HeyAgent) (`pip install hey-agent`) and Claude Code, signed in.

| System | File |
| --- | --- |
| Windows | `heycrew-windows-x64.zip` |
| macOS with Apple silicon | `heycrew-macos-arm64.tar.gz` |
| Linux | `heycrew-linux-x64.tar.gz` |

Unpack it, open a terminal in that folder and run these. On Windows, write `.\heycrew` instead of `./heycrew`.

```sh
./heycrew setup --folder path/to/your/project
heyagent start
./heycrew start --hub ${HUB}
```

Type the code it shows into the app, and send your first idea.

The files aren't signed with a paid certificate, so Windows may warn you ("More info", then "Run anyway"). macOS may block the first start: run `xattr -d com.apple.quarantine heycrew` once. `checksums.txt` has the SHA-256 of every file.
