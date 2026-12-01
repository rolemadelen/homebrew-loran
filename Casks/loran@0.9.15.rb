cask "loran@0.9.15" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.15"
  sha256 arm:   "a9101b995a64b227cafdd0093edf04e0ed10e37b0e62af0c2c224fb8f07bc154",
         intel: "664188f7b39c84da52d08ef2edcbbb6656b42d310ae98c85978c07b7265aa8be"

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
