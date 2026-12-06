class Adios < Formula
  desc "CLI for deploying and managing applications on Adios"
  homepage "https://www.adios.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.11/adios_v1.1.11_darwin_arm64.tar.gz"
      sha256 "e3595736d682ef0cd2f07af8a0dbb336d89b0a2f2a28493ebaa95ffa452b724d"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.11/adios_v1.1.11_darwin_amd64.tar.gz"
      sha256 "eb5d9e3a0eb4de31d4217db3b7a7e3baa42ee527a9517f4ef1fb6120f972a88a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.11/adios_v1.1.11_linux_arm64.tar.gz"
      sha256 "7ee76445a49041a5d63890fedd62ac6d06d90eca0998d1894a4d76d0b5c99d19"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.11/adios_v1.1.11_linux_amd64.tar.gz"
      sha256 "034e5066152bcf504aad2e8045b2c9247e1695835325cd1317d0bb08f3c65b23"
    end
  end

  def install
    bin.install "adios"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adios version")
  end
end
