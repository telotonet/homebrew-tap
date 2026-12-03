class Krab < Formula
  desc "Lightweight Kubernetes worker agent for low-powered machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.8"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.8/krab-v0.2.8-aarch64-unknown-linux-musl.tar.gz"
    sha256 "2249a4760ee6d57e23b14c734d8f16d94c3b533794b6e2a5ac0c4b7428e9238c"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.8/krab-v0.2.8-x86_64-unknown-linux-musl.tar.gz"
    sha256 "79b31fa27663fa45b8b0bf3f4ae5d047a7f4131930f7f179d10d3578e8bb8eec"
  end

  def install
    bin.install "krab"
  end

  def caveats
    <<~EOS
      krab agent needs root, cgroup v2, nftables and youki. See
      https://github.com/telotonet/krabkube/blob/main/docs/AGENT.md
    EOS
  end

  test do
    assert_match "krab agent", shell_output("#{bin}/krab 2>&1", 2)
  end
end
