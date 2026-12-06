class Hark < Formula
  desc "Lean terminal podcast player for any public RSS feed"
  homepage "https://github.com/junaydirfan/hark"
  url "https://github.com/junaydirfan/hark/releases/download/v0.1.10/hark-macos-arm64.tar.gz"
  sha256 "5132cb981c2d6a69a09ffc046e6e1b52ef7ca3b07e45b28abc79bc8ae973fbc7"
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
