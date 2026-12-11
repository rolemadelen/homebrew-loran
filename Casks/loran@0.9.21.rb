cask "loran@0.9.21" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.21"
  sha256 arm:   "c376420e033934e403bc9ac7c3be8e1dab556dbbf3b88616304138b7ea1f33bb",
         intel: "6aeb25db443ab76db13d100deffcc5d194ff87379afe5173459e34d02579b92e"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.21/loran-macosx-#{arch}-#{version}.dmg"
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
