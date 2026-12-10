# homebrew-loopea

Official Homebrew tap for [Loopea](https://useloopea.com), a free royalty-free sample browser and catalog for music producers.

## Install

```sh
brew tap 8bury/loopea
brew install --cask --no-quarantine loopea
```

Loopea desktop builds are currently ad hoc signed and not yet Apple-notarized, so `--no-quarantine` prevents Gatekeeper from blocking the first launch. If you install without `--no-quarantine`, allow Loopea once in **System Settings > Privacy & Security**.

## Update

Loopea self-updates automatically (`auto_updates true`). To force a cask reinstall:

```sh
brew reinstall --cask --no-quarantine loopea
```

## Uninstall

```sh
brew uninstall --cask loopea
```

To also remove app caches and preferences (keeps your downloaded samples in `~/Music/Loopea`):

```sh
brew uninstall --cask --zap loopea
```

## Links

- Website: https://useloopea.com
- Web app: https://useloopea.com/app/
- Sample license: https://useloopea.com/legal/license
