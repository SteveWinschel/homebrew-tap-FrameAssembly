class Frameassembly < Formula
  desc "Compile .frasm network traffic code to .pcap/.pcapng and reverse captures"
  homepage "https://github.com/SteveWinschel/FrameAssembly"
  version "3.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.4.2/frameassembly-macos-arm64.tar.gz"
      sha256 "760c8b90c20010da1094f0606917b2e0a30030a57861bceaedfff4b90f1026bc"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.4.2/frameassembly-macos-x64.tar.gz"
      sha256 "f3cf92ba533c8dcda7e7b044bb47a669e05c76ebe233d70051bbbc6a8789e218"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.4.2/frameassembly-linux-arm64.tar.gz"
      sha256 "3d9c7266ef77f2d240eff201120ecde362ebeef854c0da4240d63279819e174a"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.4.2/frameassembly-linux-x64.tar.gz"
      sha256 "fe6b0e0fdc61b15c2890480fa932c8dfb07255b2995df22134f60646044165d7"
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
    assert_match "frameassembly 3.4.2", shell_output("#{bin}/frameassembly version")
  end
end
