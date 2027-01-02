class Hotfoot < Formula
  desc "Fast git client for Rex and any terminal"
  homepage "https://github.com/danielroe/hotfoot"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.2.0/hotfoot-0.2.0-macos-arm64.tar.gz"
      sha256 "da358fa13e30987a05f0b27b695fb1b710203fb03cd6530483c3b5243bf7e760"
    end

    on_intel do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.2.0/hotfoot-0.2.0-macos-x86_64.tar.gz"
      sha256 "51792d02e6a5a4763c8ebaf86e17301725d89a5534d25f09bd5022bd6be4ab0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.2.0/hotfoot-0.2.0-linux-arm64.tar.gz"
      sha256 "88209f0b940362eaec0b45e6174e7c75b7f7b58b0e8953db91622b21909e9bac"
    end

    on_intel do
      url "https://github.com/danielroe/hotfoot/releases/download/v0.2.0/hotfoot-0.2.0-linux-x86_64.tar.gz"
      sha256 "957908b171f655ae4cce519ce6248fc059eb77b8d4eafbcd7876c1aced8592f6"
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
