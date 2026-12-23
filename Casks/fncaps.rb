# frozen_string_literal: true

cask "fncaps" do
  version "0.9.5"
  sha256 "aabfcc995e757990bc8041fe3aa1e5c0bd3e1afe123a44939a4a2d3018beb717"

  url "https://github.com/Seo650/FnCaps/releases/download/v#{version}/FnCaps-#{version}.zip"
  name "FnCaps"
  desc "Switch between three or more input sources with fn and Caps Lock"
  homepage "https://github.com/Seo650/FnCaps"

  auto_updates true
  depends_on macos: :sonoma

  app "FnCaps.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/FnCaps.app"],
        must_succeed: false
  end

  uninstall quit: "io.github.seo650.fncaps"

  zap trash: [
    "~/Library/Application Support/FnCaps",
    "~/Library/Preferences/io.github.seo650.fncaps.plist",
  ]

  caveats <<~EOS
    FnCaps is self-signed and not notarized by Apple.
    Installation removes the macOS quarantine attribute from FnCaps.app so macOS does not prompt for Open Anyway.
    If macOS still blocks the app, open System Settings > Privacy & Security and click "Open Anyway".
    Accessibility permission is required. Updates are installed from inside the app.
    If Caps Lock stops working after a crash: hidutil property --set '{"UserKeyMapping":[]}'
  EOS
end
