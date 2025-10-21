class Musicctl < Formula
  desc "Tiny Apple Music CLI: play/pause/next/prev + play \"query\" (no focus)"
  homepage "https://github.com/patrikson/musicctl"
  url "https://github.com/patrikson/musicctl/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c14ad7984d00f431ba3b32c7a68d47604fe940a01f8e67eeca9820d5a61004ba"
  license "MIT"

  depends_on macos: :catalina

  def install
    bin.install "bin/musicctl"
    # Nice short aliases:
    bin.install_symlink "musicctt play" => "play"
    bin.install_symlink "musicctl pause" => "pause"
    bin.install_symlink "musicctl next" => "next"
    bin.install_symlink "musicctl prev" => "prev"
    bin.install_symlink "musicctl info" => "info"
  end

  test do
    # Should print usage/help without crashing
    assert_match "musicctl — tiny Apple Music CLI", shell_output("#{bin}/musicctl help")
  end
end
