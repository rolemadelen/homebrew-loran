cask "loran@0.9.23" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.23"
  sha256 arm:   "fcbcdd331dd51c148dd77e647cf6627b4f35679f079683d8f373b87e051217c2",
         intel: "aadfb16874419705bf458309b75f34efd1714b3277d620f45f1618895a06afa4"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.23/loran-macosx-#{arch}-#{version}.dmg"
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
