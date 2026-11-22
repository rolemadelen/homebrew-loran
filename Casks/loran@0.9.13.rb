cask "loran@0.9.13" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.13"
  sha256 arm:   "9dbfa8ad223e0de4242fc6f4df0ab941e8988df4acc300cb9927f73799040b5d",
         intel: "1e5b6f48e1ee5436b3a3f8c79fa2374e8e9ac573981369f1b1d7cfae69b02753"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v0.9.13/loran-macosx-#{arch}-#{version}.dmg"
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
