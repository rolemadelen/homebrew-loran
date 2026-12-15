cask "loran@0.9.22" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.22"
  sha256 arm:   "bd00284fb660536d90aed998f36f7e18d8b45b687f8874e01dc5ebdd99557a71",
         intel: "41a38cfb8c79421c4261af3fc8ec37ec25a48d18ca2fe1fe78c42c8a195f6753"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.22/loran-macosx-#{arch}-#{version}.dmg"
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
