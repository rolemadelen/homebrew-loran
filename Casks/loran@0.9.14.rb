cask "loran@0.9.14" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.14"
  sha256 arm:   "d8e44c19ab7873782911ef866f299cf9f3cd3484d3f2ad9e1884001a7ee014a5",
         intel: "b8324fd9da604c1b0f4b9096efdf919506baa21568ac8eee1646c82680101370"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.14/loran-macosx-#{arch}-#{version}.dmg"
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
