class Pouletb < Formula
  desc "Download a single torrent from the command-line, then exit or keep sharing it"
  homepage "https://github.com/jfarcand/pouletb"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jfarcand/pouletb/releases/download/v0.3.0/pouletb-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "69d9bce67f98ceed2be339eae9402856f50ffa2e34ff10006a55eceedb8cbab4"
    end
    on_intel do
      url "https://github.com/jfarcand/pouletb/releases/download/v0.3.0/pouletb-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "06e4b80542f97f8445d4d5663d24638d7c8f178d941010c16d3a49dfe1c54cd9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jfarcand/pouletb/releases/download/v0.3.0/pouletb-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f81f70d17802842f25cb6a9e4d75373f50d814b2d8e20d570d7f4e58ce5d0f5a"
    end
  end

  def install
    bin.install "pouletb"
    # The macOS companion app's installer; running it is the user's choice.
    pkgshare.install Dir["macos/*"] if OS.mac?
  end

  def caveats
    on_macos do
      <<~EOS
        To open .torrent files and magnet links with pouletb in a Terminal window:
          #{opt_pkgshare}/install.sh
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pouletb --version")
    assert_match '"peer_limit": 128',
                 shell_output("#{bin}/pouletb --print-config --config #{testpath}/absent.json")
  end
end
