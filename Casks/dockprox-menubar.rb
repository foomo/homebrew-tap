# typed: false
# frozen_string_literal: true

cask "dockprox-menubar" do
  arch arm: "arm64", intel: "amd64"

  version "0.14.0"
  sha256 arm:   "42b62df56be2d2a50c2ae3dc9f51f56e88b21b96b5259fce3a172e48f70816dc",
          intel: "2b6b4fa536e5422321639d797026eea8e73d734d5638d2b1f8cbf6cc7d3a2ec4"

  url "https://github.com/foomo/dockprox/releases/download/v#{version}/dockprox-menubar_#{version}_darwin_#{arch}.zip"
  name "dockprox"
  desc "Menu bar app for dockprox, an inverse HTTP(S) proxy with SOCKS5 support"
  homepage "https://github.com/foomo/dockprox"

  depends_on macos: :big_sur

  app "Dockprox.app"

  zap trash: [
    "~/Library/Preferences/com.foomo.dockprox.plist",
  ]
end
