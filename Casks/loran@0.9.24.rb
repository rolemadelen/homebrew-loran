cask "loran@0.9.24" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.24"
  sha256 arm:   "b7efaad353030b130ab7da147a3c7a2a724f987d95cac285649ceb9ed25722ad",
         intel: "fd53e4c62780fa9f5afe169857d1853d9b05937a4fcf71f6000e0074b4f1c6ea"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.24/loran-macosx-#{arch}-#{version}.dmg"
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
