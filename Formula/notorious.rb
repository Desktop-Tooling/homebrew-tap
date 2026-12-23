class Notorious < Formula
  desc "Fast local notes, scratchpads, sticky notes, and checklists"
  homepage "https://github.com/Desktop-Tooling/notorious"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Desktop-Tooling/notorious/releases/download/v0.6.1/notorious-0.6.1-macos-arm64.zip"
      sha256 "33ae33a8848c78ae1cec04555e8627a6ce391a718508336b3e3b53afa393e714"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Desktop-Tooling/notorious/releases/download/v0.6.1/notorious-0.6.1-linux-x64.zip"
      sha256 "3e5c43652a4c466d8f6036d16b425f498592cb921e65385ea4dd093255b0d2f4"
    end
  end

  def install
    bin.install "notorious" if File.exist?("notorious")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
