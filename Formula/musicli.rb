class Musicli < Formula
  desc "YouTube Music in your terminal: search, offline favorites, history"
  homepage "https://github.com/ynoqpx/musicli"
  url "https://github.com/ynoqpx/musicli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "ae9d11a42b5c93f4cc9dd09c8ded43c09588e62a4674f740085ae1b9ebcb8b1c"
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
