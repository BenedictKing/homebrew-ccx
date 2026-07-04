cask "ccx-desktop" do
  arch arm: "arm64", intel: "amd64"
  version "2.9.34"
  sha256 arm:   "63dd28095b54c475252730320398051c1daf67992e3d74cee9f084d520751c92",
         intel: "5c02e4493dff45b1cdb8e2bc80c811aa9c47e5ed9dcd8203b126d6d075c281c6"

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
