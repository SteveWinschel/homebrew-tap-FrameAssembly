class Frameassembly < Formula
  desc "Compile .frasm network traffic code to .pcap/.pcapng and reverse captures"
  homepage "https://github.com/SteveWinschel/FrameAssembly"
  version "3.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.2/frameassembly-macos-arm64.tar.gz"
      sha256 "50adabbfb2f8235aa9dd44a429c74e45c9cd72a91447c7cc5066b0839ecea615"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.2/frameassembly-macos-x64.tar.gz"
      sha256 "6299248bdb9b6f6c0c8ea7e14c44d56bf4f01c484e3488b2166e6fe09f3e6fb6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.2/frameassembly-linux-arm64.tar.gz"
      sha256 "81b21202ec7f08ef672835ede51cba4ed4b61853ad5426ab5c23d9c8c1e9c9a2"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.2/frameassembly-linux-x64.tar.gz"
      sha256 "736844182d838039999e34b76d3a5596af178b8172b74535729499daab38b8b8"
    end
  end

  def install
    bin.install "frameassembly"
    doc.install "README.md" if File.exist?("README.md")
    pkgshare.install "quickstart.frasm" if File.exist?("quickstart.frasm")
    if Dir.exist?("completions")
      bash_completion.install "completions/frameassembly.bash" => "frameassembly" if File.exist?("completions/frameassembly.bash")
      zsh_completion.install "completions/_frameassembly" => "_frameassembly" if File.exist?("completions/_frameassembly")
      fish_completion.install "completions/frameassembly.fish" if File.exist?("completions/frameassembly.fish")
    end
  end

  test do
    assert_match "frameassembly 3.5.2", shell_output("#{bin}/frameassembly version")
  end
end
