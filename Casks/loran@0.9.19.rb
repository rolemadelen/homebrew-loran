cask "loran@0.9.19" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.19"
  sha256 arm:   "ca27c7809ef5766b5ba7d15680f5c9494c91652343978c41f3e55d7e85f24c92",
         intel: "508e9a4a6d339a4dd7fd7bca045bc1ad95d88819fcff37fa17f9bded732746e9"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.19/loran-macosx-#{arch}-#{version}.dmg"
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
