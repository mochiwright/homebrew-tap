class CanILoseData < Formula
  desc "Find Kubernetes credentials that can destroy data beyond recovery"
  homepage "https://github.com/mochiwright/can-i-lose-data"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.0/can-i-lose-data_v0.5.0_darwin_arm64.tar.gz"
      sha256 "3fdff3cd84d07706c0fa9579349f6fc25baa8886141c33798c564ecd72262e35"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.0/can-i-lose-data_v0.5.0_darwin_amd64.tar.gz"
      sha256 "7d6bbc9094ca58d804fc7f508f2a8b7b2f2157f7303829c2af43d77f06f7900f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.0/can-i-lose-data_v0.5.0_linux_arm64.tar.gz"
      sha256 "41e3d238f49afd76dc0306429d25a107c4cd7b5e9e12002bfbfd6b402ce231a1"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.0/can-i-lose-data_v0.5.0_linux_amd64.tar.gz"
      sha256 "6acecd355238e0a4e111607c59708028cf48acacaca3c1c91c15029b467f5d12"
    end
  end

  def install
    bin.install "can-i-lose-data"
    # Also usable as a kubectl plugin: kubectl can-i-lose-data ...
    bin.install_symlink "can-i-lose-data" => "kubectl-can_i_lose_data"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can-i-lose-data --version")
    assert_match "--serviceaccount", shell_output("#{bin}/can-i-lose-data 2>&1", 2)
  end
end
