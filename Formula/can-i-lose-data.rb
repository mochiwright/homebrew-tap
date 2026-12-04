class CanILoseData < Formula
  desc "Find Kubernetes credentials that can destroy data beyond recovery"
  homepage "https://github.com/mochiwright/can-i-lose-data"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.1/can-i-lose-data_v0.5.1_darwin_arm64.tar.gz"
      sha256 "35055f0b90f53c31a59d8f1753fa57f4777d1542c3dfcf8f5ee7c9825fd85b71"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.1/can-i-lose-data_v0.5.1_darwin_amd64.tar.gz"
      sha256 "0658fb01eeaff4a201538650f86af2e569e9f039808eb903515e6493bee0e7a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.1/can-i-lose-data_v0.5.1_linux_arm64.tar.gz"
      sha256 "459c735b4874a44bcd70ff5ff4415bad7eb0d2a124e16c51c13ff5de93fdf906"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.5.1/can-i-lose-data_v0.5.1_linux_amd64.tar.gz"
      sha256 "84985490f5d3eba2ade8e5658cc9ff2261c52e67dabddec72a4ee7f0a0c824f9"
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
