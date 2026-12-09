cask "loran@0.9.20" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.20"
  sha256 arm:   "dd8bc2861120c2bb579a736bbda6d4b6f4113b0fcf87692d6ddd6e976a7ab004",
         intel: "a6231b1833a0c044d96504590c939f413b674688c1b25528f802d2c15383498a"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.20/loran-macosx-#{arch}-#{version}.dmg"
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
