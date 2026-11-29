cask "caretime" do
  version "0.1.0"
  sha256 "692a334409e7c6e2a4415a9b0ac4222305119eef8ce70a7409c57bc9e1d1532c"

  url "https://github.com/addozhang/CaretIME/releases/download/v#{version}/CaretIME-#{version}.zip"
  name "CaretIME"
  desc "Lightweight macOS menu bar utility showing current input source near the cursor"
  homepage "https://github.com/addozhang/CaretIME"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "CaretIME.app"

  zap trash: [
    "~/Library/Preferences/com.addozhang.CaretIME.plist",
  ]
end
