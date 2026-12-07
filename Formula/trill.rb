class Trill < Formula
  desc "Lean terminal Spotify client that plays through Spotify's own player"
  homepage "https://github.com/junaydirfan/trill"
  url "https://github.com/junaydirfan/trill/releases/download/v0.8.1/trill-macos-arm64.tar.gz"
  sha256 "d5112589a8eedc582751d38d6f45d49d799ba4f9b869eb30841f7e3c34d680d3"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trill"
  end

  def caveats
    <<~EOS
      trill needs Spotify Premium and a one-time setup (a Soloist key, then
      `trill --update-soloist` and `trill --pair`). See:
        https://github.com/junaydirfan/trill#get-started

      Update trill with `brew upgrade trill`, not `trill --update`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trill --version")
  end
end
