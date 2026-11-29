cask "caretime" do
  version "0.1.1"
  sha256 "770d9a72e10f611ffc58c617938124fb57b7030b081d634372783776dae9e65c"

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
