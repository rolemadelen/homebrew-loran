cask "loran@0.9.20" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.20"
  sha256 arm:   "2362e901532b0d14136bcfb2d469d5a748e15b99257c5299b87d50befc923de9",
         intel: "3edab0f668d6efa6fb1e07a3d7a0a8c07ca504364bfb65b2689a56bfdff753c6"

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
