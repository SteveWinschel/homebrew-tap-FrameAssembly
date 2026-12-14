class Frameassembly < Formula
  desc "Compile .frasm network traffic code to .pcap/.pcapng and reverse captures"
  homepage "https://github.com/SteveWinschel/FrameAssembly"
  version "3.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.0/frameassembly-macos-arm64.tar.gz"
      sha256 "ee259611f886e519fdfd6023a331536115de4f87138bf9342b56ddf6a8b10138"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.0/frameassembly-macos-x64.tar.gz"
      sha256 "f4ea748da02775c1bdc53e3bf73780b1be3eb7f636416a76457e8289374c2fd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.0/frameassembly-linux-arm64.tar.gz"
      sha256 "d8ba247242d2e6ee3c3ff86ce290978b6441af829df998ebddc67407f312e6d2"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.5.0/frameassembly-linux-x64.tar.gz"
      sha256 "ce7c2118bd77f23768b8460cd7ad0c529247ddc93574bdb4eaacd3bdc8504fb7"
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
    assert_match "frameassembly 3.5.0", shell_output("#{bin}/frameassembly version")
  end
end
