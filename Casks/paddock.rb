cask "paddock" do
  version "1.0"
  sha256 "1430d36eab1a1a74ce1beedecb873cb0e457291a301c10456df7b091c572364e"

  url "https://github.com/juliangodfreybird-rgb/Paddock/releases/download/v#{version}/Paddock-#{version}.zip"
  name "Paddock"
  desc "Run Windows programs and Steam games"
  homepage "https://github.com/juliangodfreybird-rgb/Paddock"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Paddock.app"

  # Wine runs Intel code, so Paddock needs Rosetta 2.
  preflight do
    unless system("/usr/bin/arch", "-x86_64", "/usr/bin/true", out: File::NULL, err: File::NULL)
      system_command "/usr/sbin/softwareupdate",
                     args: ["--install-rosetta", "--agree-to-license"],
                     sudo: true
    end
  end

  # Paddock isn't notarized by Apple, so clear the download flag that would make macOS block it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Paddock.app"]
  end

  zap trash: [
    "~/Library/Application Support/Paddock",
    "~/Library/Preferences/com.paddock.app.plist",
  ]
end
