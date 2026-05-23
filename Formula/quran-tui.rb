class QuranTui < Formula
  desc "Terminal UI Quran audio player (standalone + multi-output)"
  homepage "https://github.com/fabhiansan/quran-tui"
  url "https://github.com/fabhiansan/quran-tui/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "fa13db0d8b9839d3b343292887696008eed35e1d821a5f36fb3b9942442e2e79"
  license "MIT"
  head "https://github.com/fabhiansan/quran-tui.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "quran-tui", shell_output("#{bin}/quran-tui --version")
  end
end
