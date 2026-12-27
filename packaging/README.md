# Distribution candidates

These files stage [v0.1.2](https://github.com/Ma1kovich/chiu/releases/tag/v0.1.2)
for review. Keep direct downloads in the public installation guide until each
channel is live and tested. For each new stable version, fetch the two versioned
assets and SHA256SUMS.txt, recompute both hashes, and check them against the
release before updating the cask and adding a WinGet version directory.
Repeat the checks below if the installer or signing changes.

## WinGet

The NSIS installer and its x64 payload lack Authenticode signatures. The
detached Tauri updater signature does not establish a Windows publisher.
WinGet community policy requires unattended installation and security scans.
Authenticode is a project goal (CHIU-51), with no blanket NSIS signing
requirement in the published WinGet policies. Confirm project approval
before submitting an unsigned build.
The installer can download the WebView2 bootstrapper if the runtime is missing.

The Package smoke tests workflow checks the manifest and release hash on PRs.
Manual dispatch also attempts both installation modes. On Windows Server 2025
the local manifest stalled at launch with a WinGet dialog for both /P and /S.
No successful Windows installation has been verified. Require a clean desktop
test before submission. Do not bypass a security prompt.

On a clean Windows 11 x64 VM with current WinGet and local manifests enabled,
run from the repository root in PowerShell as a standard user.

```powershell
$dir = 'packaging/winget/manifests/m/Ma1kovich/Chiu/0.1.2'
winget validate --manifest $dir
winget install --manifest $dir
Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Chiù' |
  Select-Object DisplayName, Publisher, DisplayVersion, UninstallString
winget list --name Chiù
winget uninstall --name Chiù --exact --silent
```

Confirm the default install and, on a fresh snapshot, an install with --silent
both finish without prompts. Both use `/S`. Check the tray app launches, quit it before
uninstalling and verify removal. Confirm per-user registration, version and
the inferred publisher `github` against the registry before copying the
`winget/manifests` tree to [winget-pkgs](https://github.com/microsoft/winget-pkgs/blob/master/doc/Policies.md).
After acceptance test `winget install --id Ma1kovich.Chiu --exact` on a clean VM.

## Project Homebrew tap

Use a disposable Mac with Homebrew on macOS 14 or newer. Test both Apple
Silicon and Intel. From the repository root, stage a local tap for testing.

```sh
brew tap-new local/chiu
mkdir -p "$(brew --repository local/chiu)/Casks"
cp packaging/homebrew/Casks/chiu.rb "$(brew --repository local/chiu)/Casks/"
brew style local/chiu/chiu
brew trust --cask local/chiu/chiu
brew audit --cask local/chiu/chiu
brew install --cask local/chiu/chiu
codesign --verify --deep --strict --verbose=2 /Applications/Chiù.app
codesign -dv --verbose=4 /Applications/Chiù.app
```

Launch from Finder. The universal app is ad-hoc signed and non-notarized.
If blocked, verify the release source and use **System Settings → Privacy &
Security → Open Anyway**. Confirm the menu bar appears, quit and run
`brew uninstall --cask local/chiu/chiu`. Defer publication if normal
installation or approval fails. Keep Gatekeeper and quarantine intact.

With owner approval, copy `homebrew/Casks/chiu.rb` to `Casks/chiu.rb` in
`Ma1kovich/homebrew-chiu`. This is a [third-party tap](https://docs.brew.sh/Taps).
Verify `brew install --cask ma1kovich/chiu/chiu` from a clean Mac before
advertising that command with the same first-launch guidance.
