class Multimux < Formula
  desc "Multi-window and multiplexed desktop utility"
  homepage "https://github.com/Desktop-Tooling/multimux"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Desktop-Tooling/multimux/releases/download/v0.2.2/multimux-0.2.2-macos-arm64.zip"
      sha256 "46fad5e705520748f85d1134a321a8715c0908a7a0fb185ebb57eec960f67ec7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Desktop-Tooling/multimux/releases/download/v0.2.2/multimux-0.2.2-linux-x64.zip"
      sha256 "b3d85ba6e703364ae6fea554d90b46351f25af631e6c9ea71b6d53433b62742b"
    end
  end

  def install
    bin.install "multimux" if File.exist?("multimux")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
