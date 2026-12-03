class CanILoseData < Formula
  desc "Find Kubernetes credentials that can destroy data beyond recovery"
  homepage "https://github.com/mokshitha-y/can-i-lose-data"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.2.0/can-i-lose-data_v0.2.0_darwin_arm64.tar.gz"
      sha256 "c963614af2a65d0d3534c8e7168bd250f10e9cb15fbc8181d3881fdcf5d0669e"
    end
    on_intel do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.2.0/can-i-lose-data_v0.2.0_darwin_amd64.tar.gz"
      sha256 "7d6f0dceecda61c2d9b93f8e9b711db00d1bd2be6006fff93964845073d0f681"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.2.0/can-i-lose-data_v0.2.0_linux_arm64.tar.gz"
      sha256 "6cdb6008d816dac200fbe017783acd368c6589dc3caf1723d22c0b6fc1b25846"
    end
    on_intel do
      url "https://github.com/mokshitha-y/can-i-lose-data/releases/download/v0.2.0/can-i-lose-data_v0.2.0_linux_amd64.tar.gz"
      sha256 "eebb5002cdb021eb36dddee37e713987ff1ec987d66332779e468536537f6858"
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
