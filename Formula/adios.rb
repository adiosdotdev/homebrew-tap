class Adios < Formula
  desc "CLI for deploying and managing applications on Adios"
  homepage "https://www.adios.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.10/adios_v1.1.10_darwin_arm64.tar.gz"
      sha256 "f086bc6b78eb1c11099459acbc3af5093027d1c0f1ecf635f4bddd1504f6f141"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.10/adios_v1.1.10_darwin_amd64.tar.gz"
      sha256 "4265332bae34122151ce9ee8c95971f89b97df8ff027e163375370a67e89317a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.10/adios_v1.1.10_linux_arm64.tar.gz"
      sha256 "365fa5199929cc719f1d4785b66d58e0970e7b83d4a51499100703111c83aefa"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.10/adios_v1.1.10_linux_amd64.tar.gz"
      sha256 "81e55e1282e1e575dce4decb19375399b52921f557c632daf35e7564053ed422"
    end
  end

  def install
    bin.install "adios"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adios version")
  end
end
