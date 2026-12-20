class Frameassembly < Formula
  desc "Compile .frasm network traffic code to .pcap/.pcapng and reverse captures"
  homepage "https://frameassembly-lang.dev/"
  version "3.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.7.0/frameassembly-macos-arm64.tar.gz"
      sha256 "8f7543856597a07f0d7b91e1eaaac3781aafb7184ae87dff94d613c6f56499b5"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.7.0/frameassembly-macos-x64.tar.gz"
      sha256 "966e0ff2462fcf7ec8094f38e484442f919f67877647022fb4c63e1643477c0f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.7.0/frameassembly-linux-arm64.tar.gz"
      sha256 "aad652b7eab11c7a4c23fcf5daa550afe7f04f9596ef8fde5a0e4996d8ddcc46"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.7.0/frameassembly-linux-x64.tar.gz"
      sha256 "49b4d262ac9183204614fefb5ab12f433f83ed2a020c1b53e267e66f264b15f5"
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
    assert_match "frameassembly 3.7.0", shell_output("#{bin}/frameassembly version")
  end
end
