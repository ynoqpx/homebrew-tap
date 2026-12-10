class Musicli < Formula
  desc "YouTube Music in your terminal: search, offline favorites, history"
  homepage "https://github.com/ynoqpx/musicli"
  url "https://github.com/ynoqpx/musicli/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "41b3811a9cc7a4e31cb978aabc1fb72fe0e0bd64f1dd68430bb85bc2e909f256"
  license "MIT"
  head "https://github.com/ynoqpx/musicli.git", branch: "master"

  depends_on "deno" # JS challenge solver for yt-dlp
  depends_on "fzf"
  depends_on "jq"
  depends_on "mpv"
  depends_on "yt-dlp"

  uses_from_macos "curl"
  uses_from_macos "zsh"

  def install
    libexec.install "bin", "lib", "VERSION"
    bin.install_symlink libexec/"bin/musicli"
  end

  def caveats
    <<~EOS
      Data lives in ~/.local/share/musicli. Stop background mpv: musicli stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/musicli version")
  end
end
