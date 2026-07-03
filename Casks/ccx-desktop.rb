cask "ccx-desktop" do
  arch arm: "arm64", intel: "amd64"
  version "2.9.32"
  sha256 arm:   "4883156d232346fe809708b1dd8e906484e4570cb1b07f2795d35ea9e36a72eb",
         intel: "8c25dab5a55619cf64f97b1bce91b89cee6305e9dd68765fefc0b542ec4b594d"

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
