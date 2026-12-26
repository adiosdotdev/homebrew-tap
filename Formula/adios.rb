class Adios < Formula
  desc "CLI for deploying and managing applications on Adios"
  homepage "https://www.adios.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.14/adios_v1.1.14_darwin_arm64.tar.gz"
      sha256 "38e6fe6a8388a54892fd5ee3e54ff2463125efdb1c9bb59380757a9fbb0ddec9"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.14/adios_v1.1.14_darwin_amd64.tar.gz"
      sha256 "501077c99dac943084747fac1b08136186e9ad627d7bf99900e589ea36b966ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.14/adios_v1.1.14_linux_arm64.tar.gz"
      sha256 "82b3aa3c96c3c0ec1a11198561624db1658c511479b80d59d9800b3fe97c5cc0"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.14/adios_v1.1.14_linux_amd64.tar.gz"
      sha256 "eded0104c50251d90d7e2b7664078bbec7eb5890dfb133cbf038bab51083dc71"
    end
  end

  def install
    bin.install "adios"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adios version")
  end
end
