class Nocturne < Formula
  desc "Nocturne desktop utility"
  homepage "https://github.com/Desktop-Tooling/nocturne"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Desktop-Tooling/nocturne/releases/download/v0.1.0/nocturne-0.1.0-macos-arm64.tar.gz"
      sha256 "60140d9d02660566c1d5e95216424a836010e278fea4389a2520a66afe3f98e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Desktop-Tooling/nocturne/releases/download/v0.1.0/nocturne-0.1.0-linux-arm64.tar.gz"
      sha256 "961ae3e064c95d13e1008867bdea7b08a4f71d79d6706c01de1acafe47555af2"
    end
    on_intel do
      url "https://github.com/Desktop-Tooling/nocturne/releases/download/v0.1.0/nocturne-0.1.0-linux-x64.tar.gz"
      sha256 "dbab03d161161d931be7584d7d271775035c488061643ceebe099dd00bab2b0e"
    end
  end

  def install
    bin.install "nocturne" if File.exist?("nocturne")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
