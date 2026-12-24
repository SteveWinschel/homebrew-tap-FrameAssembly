class Frameassembly < Formula
  desc "Compile .frasm network traffic code to .pcap/.pcapng and reverse captures"
  homepage "https://frameassembly-lang.dev/"
  version "3.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.8.0/frameassembly-macos-arm64.tar.gz"
      sha256 "ae73b04f643b6e19b6c2c555a00e87d948a32576e1cb555a88bd3d82330cb53a"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.8.0/frameassembly-macos-x64.tar.gz"
      sha256 "ebc37e240fe6dd0c26e6148524a2fab8e9fa4fd5c477e6d7e593be9a49391af0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.8.0/frameassembly-linux-arm64.tar.gz"
      sha256 "96a4203fb5a41e056d7ffc29ccfe15e58204d55e301bf407b8ec16cc0d13d01a"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.8.0/frameassembly-linux-x64.tar.gz"
      sha256 "96eda4aa923af9fefe0731850e4360444a07ec328a3ece221b9c0dbc090d6574"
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
    assert_match "frameassembly 3.8.0", shell_output("#{bin}/frameassembly version")
  end
end
