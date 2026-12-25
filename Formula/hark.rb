class Hark < Formula
  desc "Lean terminal podcast player for any public RSS feed"
  homepage "https://github.com/junaydirfan/hark"
  url "https://github.com/junaydirfan/hark/releases/download/v0.1.11/hark-macos-arm64.tar.gz"
  sha256 "699aa1e10e61fc5e9800bb5150c4a99a5e504461086486459e6748e82c5ae0ec"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hark"
  end

  def caveats
    <<~EOS
      Update hark with `brew upgrade hark`, not `hark --update`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hark --version")
  end
end
