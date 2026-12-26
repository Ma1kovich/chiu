cask "chiu" do
  version "0.1.2"
  sha256 "88eafaccbbd0a2f2270fa0841c9ef4130a1128675ce0b17d06541c2f08759eac"

  url "https://github.com/Ma1kovich/chiu/releases/download/v#{version}/chiu.dmg"
  name "Chiù"
  desc "Menu bar utility to prevent idle system sleep during downloads or on demand"
  homepage "https://github.com/Ma1kovich/chiu"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Chiù.app"

  caveats <<~EOS
    Chiù is ad-hoc signed and not notarized. If macOS blocks first launch,
    verify the source before choosing Open Anyway in System Settings →
    Privacy & Security.
  EOS
end
