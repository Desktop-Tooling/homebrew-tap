class Notorious < Formula
  desc "Cross-platform desktop notes, checklists, and canvas studio"
  homepage "https://github.com/Desktop-Tooling/notorious"
  version "0.2.2"
  license "BSL-1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Desktop-Tooling/notorious/releases/download/v0.2.2/notorious-0.2.2-macos-arm64.zip"
      sha256 "d2af3fbf5deef574f0fb83e3bf1b6c3b110ec9cecc71294e581032d119ffa2c1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Desktop-Tooling/notorious/releases/download/v0.2.2/notorious-0.2.2-linux-x64.zip"
      sha256 "02be65736b0c16ee0c697eccf06fd79b86907d68ffa84e4f3a6ddcb713d36e7e"
    end
  end

  def install
    bin.install "notorious"
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "README.adoc" if File.exist?("README.adoc")
  end

  test do
    assert_match "Notorious", shell_output("#{bin}/notorious --version")
  end
end