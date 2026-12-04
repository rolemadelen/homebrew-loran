cask "loran@0.9.17" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.17"
  sha256 arm:   "7f0c1660d2241b5338b2a02dde7c09eeb899e9cf41acce15c81447fe8e5fd73f",
         intel: "832d486033d5b0e89560d1814b7cd3a7d6d5facbff9a1bd291d8305dd937a18e"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.17/loran-macosx-#{arch}-#{version}.dmg"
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
