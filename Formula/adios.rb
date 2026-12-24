class Adios < Formula
  desc "CLI for deploying and managing applications on Adios"
  homepage "https://www.adios.dev"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.12/adios_v1.1.12_darwin_arm64.tar.gz"
      sha256 "a81252071c1aace1bec601bee1718721eb63db9551f058928dc73f6765410493"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.12/adios_v1.1.12_darwin_amd64.tar.gz"
      sha256 "07333fd2f7f4f8c56110f29010c85e58be6976c0d35db41bba9404eaa8805dab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.12/adios_v1.1.12_linux_arm64.tar.gz"
      sha256 "199ceecf564046f94182376ef54191f8aa9bef09d8812ecdd3cef943f4e10e99"
    else
      url "https://github.com/adiosdotdev/cli/releases/download/v1.1.12/adios_v1.1.12_linux_amd64.tar.gz"
      sha256 "df11520aefa24190295473b89e640ae3a7c72d31837906a63bc6881499952373"
    end
  end

  def install
    bin.install "adios"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adios version")
  end
end
