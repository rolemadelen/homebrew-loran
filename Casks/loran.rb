cask "loran" do
  arch arm: "aarch64", intel: "intel"

  version "0.9.18"
  sha256 arm:   "816fce31875d1a4cdb6e8e648e870db528df911d5333cb6f2c22fedf2404910c",
         intel: "f45ecb6c1d8384ad125686864b980c4d08b753faa61523ebe7cfd4f6340f0ac6"

  url "https://gitlab.com/jiiyoo17/loran-releases/-/raw/main/releases/v#{version}/loran-macosx-#{arch}-#{version}.dmg"
  name "Loran"
  desc "Markdown note-taking app"
  homepage "https://loran.day/"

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
