class Folio < Formula
  desc "Visual Typst document studio with direct page editing, split live preview, math palette, and generic version history"
  homepage "https://github.com/Desktop-Tooling/folio"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Desktop-Tooling/folio/releases/download/v0.1.0/folio-0.1.0-macos-arm64.zip"
      sha256 "981be383ee1d6b846e92c83ab3423c6775e64c7de798f2f9961985d85c2f52a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Desktop-Tooling/folio/releases/download/v0.1.0/folio-0.1.0-linux-x64.zip"
      sha256 "a34d9a6ddccd61c78f4768c74e3a238e3c773ea452373136cc5dc885298c5e6d"
    end
  end

  def install
    bin.install "folio" if File.exist?("folio")
    bin.install "typst-worker" if File.exist?("typst-worker")
    bin.install "repodrive-vfsd" if File.exist?("repodrive-vfsd")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
