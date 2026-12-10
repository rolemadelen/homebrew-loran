cask "loran@0.9.21" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.21"
  sha256 arm:   "3f7f32a73f38dec408dcb458b1756a3a421e2c7a49a5ca0b73a2337176c246fc",
         intel: "c087abc201d13319c48e645669710bcac0c009360be0b6c8592af9b97024cadf"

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
