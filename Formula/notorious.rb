class Notorious < Formula
  desc "Sticky notes, notepad, checklists, and canvas studio"
  homepage "https://github.com/Desktop-Tooling/notorious"
  version "0.3.0"
  license "BSL-1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Desktop-Tooling/notorious/releases/download/v0.3.0/notorious-0.3.0-macos-arm64.zip"
      sha256 "a8fe0c509a2e92414bb0724fea7e5ff10d1b6c42659812bf75933cbd5e0cc5df"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Desktop-Tooling/notorious/releases/download/v0.3.0/notorious-0.3.0-linux-x64.zip"
      sha256 "98b0cf96a3fa0dee4ff097dee55361d4884d64571aa3510f6ddf142a3d00d6ed"
    end
  end

  def install
    bin.install "notorious"
    prefix.install "Info.plist" if File.exist?("Info.plist")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "README.adoc" if File.exist?("README.adoc")
  end

  test do
    assert_match "Notorious", shell_output("#{bin}/notorious --version")
  end
end