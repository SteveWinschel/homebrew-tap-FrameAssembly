class Frameassembly < Formula
  desc "Compile .frasm network traffic code to .pcap/.pcapng and reverse captures"
  homepage "https://github.com/SteveWinschel/FrameAssembly"
  version "3.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.6.0/frameassembly-macos-arm64.tar.gz"
      sha256 "1635db29396732d4863be2ec57a795578e44d4560bd48c4c14061c1d9b3218a2"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.6.0/frameassembly-macos-x64.tar.gz"
      sha256 "6e87311ef55ff1b6774d5a2fa45ae3a6e45c3a82f8c63a573d6ff6c2dea1bbb0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.6.0/frameassembly-linux-arm64.tar.gz"
      sha256 "b0337c1b8af393f4777d4f4adbfd0e20376e8ba15c0180ac4cc3c83a6a402833"
    else
      url "https://github.com/SteveWinschel/FrameAssembly/releases/download/v3.6.0/frameassembly-linux-x64.tar.gz"
      sha256 "92c5c4fcd956bf33738fceb94defee10d671764be1b491e33f4635159ed1c334"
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
    assert_match "frameassembly 3.6.0", shell_output("#{bin}/frameassembly version")
  end
end
