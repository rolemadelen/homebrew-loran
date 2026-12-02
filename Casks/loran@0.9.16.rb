cask "loran@0.9.16" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.16"
  sha256 arm:   "c57e1e09c4ccf0265644ace89802d5a4bca34281d549f49d9e90d968c1730a6b",
         intel: "2abed3d7e970fab0400918f1ce724d1a8916c00d9fbb5dca8c2225f926a16694"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.16/loran-macosx-#{arch}-#{version}.dmg"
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
