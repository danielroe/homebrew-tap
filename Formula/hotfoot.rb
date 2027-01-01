class Hotfoot < Formula
  desc "Fast git client for Rex and any terminal"
  homepage "https://github.com/danielroe/hotfoot"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.1.0/hotfoot-0.1.0-macos-arm64.tar.gz"
      sha256 "bb37ed140ed9c5c1a7199ade382ee7bc7d55007c296340c0c4adf98b4e3adfa2"
    end

    on_intel do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.1.0/hotfoot-0.1.0-macos-x86_64.tar.gz"
      sha256 "4590259d71684a5e31ebe66d189d93bbbe45f9afde1f1144e68d4c46aae5e5ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.1.0/hotfoot-0.1.0-linux-arm64.tar.gz"
      sha256 "1b2443483bff9ab0b0eabb2169c4c5603293a7655ed0bca358267ead125cd2b6"
    end

    on_intel do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.1.0/hotfoot-0.1.0-linux-x86_64.tar.gz"
      sha256 "96285e8ed9613ad5b1a2ae4c98e5835a97440942aafc366cfd07e31d223bd5fd"
    end
  end

  def install
    bin.install "hotfoot"
    pkgshare.install "rex" if File.exist?("rex/init.lua")
  end

  def caveats
    <<~EOS
      To use hotfoot as a Rex block plugin, copy the sample config into your Rex config:
        #{opt_pkgshare}/rex/init.lua
    EOS
  end

  test do
    assert_match "hotfoot #{version}", shell_output("#{bin}/hotfoot --version")
  end
end
