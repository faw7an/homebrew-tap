# faw7an's Homebrew tap

Small, native Mac apps, installed and updated with [Homebrew](https://brew.sh).

<table>
<tr>
<td align="center" width="33%"><a href="https://github.com/faw7an/island"><img src="https://raw.githubusercontent.com/faw7an/island/main/docs/images/player.png" alt="Island's player under the notch"></a></td>
<td align="center" width="33%"><a href="https://github.com/faw7an/kcdbar"><img src="https://raw.githubusercontent.com/faw7an/kcdbar/main/docs/images/now-playing.png" alt="KCDBar controlling music on a phone"></a></td>
<td align="center" width="33%"><a href="https://github.com/faw7an/vitals"><img src="https://raw.githubusercontent.com/faw7an/vitals/main/docs/images/panel.jpg" alt="The Vitals panel"></a></td>
</tr>
<tr>
<td valign="top"><b><a href="https://github.com/faw7an/island">Island</a></b><br>A Dynamic Island for the notch: see and control your music.<br><i>macOS 26+, MacBook with a notch</i></td>
<td valign="top"><b><a href="https://github.com/faw7an/kcdbar">KCDBar</a></b><br>Your phone in the menu bar, over KDE Connect.<br><i>macOS 14+, also needs <a href="https://github.com/bethropolis/kcd">kcd</a></i></td>
<td valign="top"><b><a href="https://github.com/faw7an/vitals">Vitals</a></b><br>Battery temperature, CPU, memory and storage in the Dock.<br><i>macOS 26+</i></td>
</tr>
</table>

## Install an app

<!-- CASK_TABLE_START -->
| Cask | Description | Platform | Install |
|---|---|---|---|
| [`island`](https://github.com/faw7an/island) | Dynamic Island music player for the notch | macOS (Apple Silicon) | `brew install --cask faw7an/tap/island` |
| [`kcdbar`](https://github.com/faw7an/kcdbar) | Native menu bar client for the kcd daemon | macOS (Apple Silicon, Intel) | `brew install --cask faw7an/tap/kcdbar` |
| [`vitals`](https://github.com/faw7an/vitals) | Dock panel showing battery temperature, CPU, memory and storage history | macOS (Apple Silicon) | `brew install --cask faw7an/tap/vitals` |
<!-- CASK_TABLE_END -->

Homebrew may ask you to trust the cask first. Using the full name, as above,
trusts only that app, not the whole tap. Homebrew does not open apps after
installing them, so start it from Applications.

## Update or remove

```sh
brew update && brew upgrade --cask island   # or kcdbar, vitals
brew uninstall --cask island
```

## These casks bypass Gatekeeper

The apps are not notarized by Apple, because that needs a paid developer
account. After each install or upgrade, the cask removes the
`com.apple.quarantine` attribute from **its own app only**, so macOS skips the
first-launch safety check for that app. It does not change your Gatekeeper
settings or any other app.

Each download is pinned to a SHA-256 checksum, so Homebrew refuses a file that
has changed since it was published. That does not prove an app is safe:
**install only what you trust.** Every app is open source, and its README
explains how to build it yourself instead.

## For maintainers

<details>
<summary>Add an app, or update a cask from a release workflow</summary>

Add `Casks/<name>.rb` with a version, and a URL and SHA-256 for each
architecture (`on_arm`, `on_intel`). Then call the shared workflow from the
app's release workflow:

```yaml
jobs:
  publish-homebrew:
    needs: [build]
    uses: faw7an/homebrew-tap/.github/workflows/update-cask.yml@main
    with:
      tap_repository: faw7an/homebrew-tap
      cask: my-app
      version: 1.2.3
      source_repository: faw7an/my-app
      artifact_pattern: MyApp-macos-*
      asset_map: '{"on_arm":"MyApp-arm64.dmg","on_intel":"MyApp-x86_64.dmg"}'
    secrets:
      tap_token: ${{ secrets.HOMEBREW_TAP_GITHUB_TOKEN }}
```

It publishes the files as a release here, writes their checksums into the cask,
and refreshes the table above. The keys in `asset_map` must match the cask's
architecture blocks. The token needs Contents read and write access to this
repository; without a token, the update is skipped.

The cask table is generated from `Casks/` by `scripts/generate_cask_table.py`,
so do not edit it by hand.

</details>
