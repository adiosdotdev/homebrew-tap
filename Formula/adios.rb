class Adios < Formula
  desc "CLI for deploying and managing applications on Adios"
  homepage "https://www.adios.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.13/adios_v1.1.13_darwin_arm64.tar.gz"
      sha256 "46013d13d050df7fd2650339cd5a21a97a09461a790a45226c0790c44b7d3979"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.13/adios_v1.1.13_darwin_amd64.tar.gz"
      sha256 "324f1fee05bb42823981d90a8d6dc9518eb006b04bf95a9ee0ae29c4aa7190b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.13/adios_v1.1.13_linux_arm64.tar.gz"
      sha256 "930be681a94c3a93292de19a810e18e2686eae37c47a0004ee60c3afff0fbeab"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.13/adios_v1.1.13_linux_amd64.tar.gz"
      sha256 "f5fa21e7bef1dd353b63f4db7beafe2f97f9961cde4178b99b03c28e91ffeb80"
    end
  end

  def install
    bin.install "adios"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adios version")
  end
end
