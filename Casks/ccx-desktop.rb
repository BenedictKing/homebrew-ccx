cask "ccx-desktop" do
  arch arm: "arm64", intel: "amd64"
  version "2.9.36"
  sha256 arm:   "db97086e21f3fc33b32e6673066b4f5c9bc059420aa4743a250179490a6ecdb8",
         intel: "d9079fbfe060e447dcc17db5c4358d22dcc512c61e794c6514fa2db66cb5d21e"

  url "https://github.com/BenedictKing/ccx/releases/download/v#{version}/CCX-Desktop-#{version}-darwin-#{arch}.dmg",
      verified: "github.com/BenedictKing/ccx/"
  name "CCX Desktop"
  desc "Multi-upstream AI API proxy and protocol conversion gateway"
  homepage "https://github.com/BenedictKing/ccx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :catalina

  app "CCX Desktop.app"
end
