cask "voiremote" do
  version "0.3.9"
  sha256 "6a17999ee1152b5a09e3e19613cab307da3193ba4fd99dfa6f67aaaf488ee225"

  url "https://github.com/realDGD/VoiRemote/archive/df8a18542ed8d00533aef4d82ca6577cf488b0fd.tar.gz"
  name "VoiRemote"
  desc "Native macOS remote key mapping and voice app compiled with CLT"
  homepage "https://github.com/realDGD/VoiRemote"

  depends_on macos: :sonoma

  preflight_steps do
    run "/bin/bash", args: ["scripts/build-cask.sh", "0.3.9", "df8a18542ed8d00533aef4d82ca6577cf488b0fd", "6a17999ee1152b5a09e3e19613cab307da3193ba4fd99dfa6f67aaaf488ee225"],
                      chdir: "VoiRemote-df8a18542ed8d00533aef4d82ca6577cf488b0fd", print_stdout: true,
                      env: { "DEVELOPER_DIR" => "/Library/Developer/CommandLineTools" }
  end

  installer script: {
    executable: "VoiRemote-df8a18542ed8d00533aef4d82ca6577cf488b0fd/scripts/install-cask-app.sh",
    args: ["#{appdir}/VoiRemote.app", "df8a18542ed8d00533aef4d82ca6577cf488b0fd"],
  }
  binary "VoiRemote-df8a18542ed8d00533aef4d82ca6577cf488b0fd/packaging/homebrew/voiremote"

  postflight_steps do
    remove ["VoiRemote-df8a18542ed8d00533aef4d82ca6577cf488b0fd/.build", "VoiRemote-df8a18542ed8d00533aef4d82ca6577cf488b0fd/.swiftpm"], recursive: true
  end

  uninstall quit: "dev.voiremote.app",
            script: {
              executable: "VoiRemote-df8a18542ed8d00533aef4d82ca6577cf488b0fd/scripts/uninstall-cask-app.sh",
              args: ["#{appdir}/VoiRemote.app", "df8a18542ed8d00533aef4d82ca6577cf488b0fd"],
            }

  zap trash: [
    "~/Library/Application Support/VoiRemote",
    "~/Library/Caches/dev.voiremote.app",
    "~/Library/Preferences/ByHost/dev.voiremote.app.*.plist",
    "~/Library/Preferences/dev.voiremote.app.plist",
    "~/Library/Saved Application State/dev.voiremote.app.savedState",
  ]

  caveats <<~EOS
    This single cask compiles the fixed source archive using Swift 6 Command Line Tools.
    It installs one app in Applications; no companion formula or audio driver is installed.
    Source builds use identifier-only ad-hoc signing, which does not authenticate the signer.
    Changing from older hash-bound builds may require re-authorizing this app once.
    Gatekeeper approval is separate; this app is not Developer ID signed or notarized.
    Run voiremote --self-check to check the installed configuration code without devices.
    Uninstall with brew uninstall --cask realdgd/voiremote/voiremote; add --zap to clear this app's settings.
    brew test supports formulae only; source checks run during installation.
  EOS
end
