cask "loran@0.9.26" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.26"
  sha256 arm:   "e1bf6c067495d62040b20edf21a9ddf40daeda0d66286c9210ab457aa15e7486",
         intel: "86c2640a13d92ef49b62b4586a3900323853bee6ca8c2ddf6aa5397d32285a2e"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.26/loran-macosx-#{arch}-#{version}.dmg"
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
