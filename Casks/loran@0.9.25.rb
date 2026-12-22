cask "loran@0.9.25" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.25"
  sha256 arm:   "088e6b271e2b4419c78ff48810a939ace46817894388b19f49bbf34665ef1dd3",
         intel: "49e7bd6a818943e6bc8b3087c7e9a04e0d695d4850382c707d4ba526f891307a"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.25/loran-macosx-#{arch}-#{version}.dmg"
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
