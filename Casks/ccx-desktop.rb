cask "ccx-desktop" do
  arch arm: "arm64", intel: "amd64"
  version "2.9.29"
  sha256 arm:   "4d22f9576921013d9b9908b4f2d2d319e179c43a90bd968c5f36404c2b643481",
         intel: "ab6581e24c14836efcc0a3e2fbb7d683874301cd94725a12fe842dd15ef8107b"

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
