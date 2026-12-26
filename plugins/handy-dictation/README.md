# Handy Dictation for Hermes Desktop

[Русский](README.ru.md)

An unofficial microphone button for the Hermes composer. Your installed copy of Handy performs dictation with its current model and settings. The plugin adds no cloud API and does not submit messages.

**Requirements:** Windows, local Hermes Desktop with Desktop Plugins support, and the Hermes CLI on `PATH`. This bridge does not support macOS, Linux, or a remote Hermes gateway. Handy itself is cross-platform.

## Install

1. **Install [Handy for Windows](https://github.com/cjpais/Handy/releases/latest) first**, for your current user. Launch it, download a model and test the Handy hotkey.
2. **Install the plugin.** Download and extract the [repository ZIP](https://github.com/rusanoff1983-del/Hermes/archive/refs/heads/main.zip). Run `plugins/handy-dictation/install.bat`.
3. Press `Ctrl + K` in Hermes Desktop and choose **Reload desktop plugins**. Click the Handy microphone, speak, and click it again. Review the draft before sending.

The bridge calls `handy.exe --toggle-transcription`. The installer expects `%LOCALAPPDATA%\Handy\handy.exe` and refuses to overwrite differing plugin files.

To disable the integration, run `hermes plugins disable handy-dictation`. To hide the button too, remove `desktop-plugins/handy-dictation` from your Hermes home and reload desktop plugins. Handy itself is unaffected.

## Credits

- **Handy:** [CJ Pais and contributors](https://github.com/cjpais/Handy), [MIT license](https://github.com/cjpais/Handy/blob/main/LICENSE).
- **Hermes integration:** [rusanoff1983-del](https://github.com/rusanoff1983-del). This plugin does not bundle Handy or its models.
