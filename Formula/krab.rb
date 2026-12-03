class Krab < Formula
  desc "Lightweight Kubernetes worker agent for low-powered machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.9"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.9/krab-v0.2.9-aarch64-unknown-linux-musl.tar.gz"
    sha256 "b1217886643ab4c66b746a83983289c31ef2b35c2eb2104417934c11eff5d521"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.9/krab-v0.2.9-x86_64-unknown-linux-musl.tar.gz"
    sha256 "2d14f5db4abff2693ef32da071b84cdb7b1b207284120817d8ccacab90b1f918"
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
