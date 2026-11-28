cask "voiremote" do
  version "0.3.8"
  sha256 "14fff7a21975e5b4abd1c87bb54d104aa20e6db17421fb2cd6865b5718e47147"

  url "https://github.com/realDGD/VoiRemote/archive/712ed71952f33c0d4a597b6ac175590577f9ff45.tar.gz"
  name "VoiRemote"
  desc "Native macOS remote key mapping and voice app compiled with CLT"
  homepage "https://github.com/realDGD/VoiRemote"

  depends_on macos: :sonoma

  preflight_steps do
    run "/bin/bash", args: ["scripts/build-cask.sh", "0.3.8", "712ed71952f33c0d4a597b6ac175590577f9ff45", "14fff7a21975e5b4abd1c87bb54d104aa20e6db17421fb2cd6865b5718e47147"],
                      chdir: "VoiRemote-712ed71952f33c0d4a597b6ac175590577f9ff45", print_stdout: true,
                      env: { "DEVELOPER_DIR" => "/Library/Developer/CommandLineTools" }
  end

  installer script: {
    executable: "VoiRemote-712ed71952f33c0d4a597b6ac175590577f9ff45/scripts/install-cask-app.sh",
    args: ["#{appdir}/VoiRemote.app", "712ed71952f33c0d4a597b6ac175590577f9ff45"],
  }
  binary "VoiRemote-712ed71952f33c0d4a597b6ac175590577f9ff45/packaging/homebrew/voiremote"

  postflight_steps do
    remove ["VoiRemote-712ed71952f33c0d4a597b6ac175590577f9ff45/.build", "VoiRemote-712ed71952f33c0d4a597b6ac175590577f9ff45/.swiftpm"], recursive: true
  end

  uninstall quit: "dev.voiremote.app",
            script: {
              executable: "VoiRemote-712ed71952f33c0d4a597b6ac175590577f9ff45/scripts/uninstall-cask-app.sh",
              args: ["#{appdir}/VoiRemote.app", "712ed71952f33c0d4a597b6ac175590577f9ff45"],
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
