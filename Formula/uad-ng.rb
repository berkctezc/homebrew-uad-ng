class UadNg < Formula
  desc "Universal Android Debloater Next Generation"
  homepage "https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation"
  version "1.2.0"

  on_macos do
	  if Hardware::CPU.arm?
	    url "https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/releases/download/v1.2.0/uad-ng-macos.tar.gz"
	    sha256 "bba4bfdae1f716717e6094fbd9fd88ed859a43ae023bdecd4c42abacc523a7bd"
	  else
	    url "https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/releases/download/v1.2.0/uad-ng-macos-intel.tar.gz"
	    sha256 "1dca8136499c5fc3785ce832fbf572575ec1f88f3ecdeb9ac829cbc639682b33"
	  end
  end

  on_linux do
      if Hardware::CPU.intel?
        url "https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/releases/download/v1.2.0/uad-ng-linux.tar.gz"
        sha256 "c4033ad00864a4976e05f0bfde99a040a889c6204d250a8356045a49187b1013"
      end
    end

  depends_on "android-platform-tools"

  def install
    bin.install "uad-ng-macos" => "uad-ng"
  end

  test do
    system "#{bin}/uad-ng", "--version"
  end
end