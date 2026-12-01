cask "loran@0.9.15" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.15"
  sha256 arm:   "b9b5b97fdfa7d8ba6ab663febe162cfeab4559fb48071ac08b3572868d623302",
         intel: "2decbaf83b84a52b29bab6e4c24ad6ec3e15d436b2306a9aa13f6ddc9c24cef2"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.15/loran-macosx-#{arch}-#{version}.dmg"
  name "Loran"
  desc "Markdown note-taking app"
  homepage "https://loran.day/"

  # Same app name/bundle as the main cask — only one can be installed at a time
  conflicts_with cask: "loran"
  depends_on :macos

  app "loran.app"

  # Loran isn't Apple-notarized yet, so the quarantine flag set on
  # download would otherwise trigger Gatekeeper's "Apple could not
  # verify..." dialog on first launch. Stripping it here means brew
  # install is the only step a user needs - no right-click-Open dance.
  # A missing flag isn't an error.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{appdir}}/loran.app"],
        must_succeed: false,
        print_stderr: false
  end
end
