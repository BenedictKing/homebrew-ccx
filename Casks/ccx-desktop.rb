cask "ccx-desktop" do
  arch arm: "arm64", intel: "amd64"
  version "2.9.28"
  sha256 arm:   "1542ca44f0c881b4e3f0b0c2cab237977f7b5d1ca8f114bfda460aa19d8b161c",
         intel: "9a6afddfd137a2bfdc4f924fc847d0c3b89c2ce143a5af95d19fc67d74338f62"

  url "https://github.com/BenedictKing/ccx/releases/download/v#{version}/CCX-Desktop-#{version}-darwin-#{arch}.dmg",
      verified: "github.com/BenedictKing/ccx/"
  name "CCX Desktop"
  desc "Multi-upstream AI API proxy and protocol conversion gateway"
  homepage "https://github.com/BenedictKing/ccx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "CCX Desktop.app"
end
