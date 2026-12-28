cask "passbook" do
  version "0.1.0"
  sha256 "5fa3c485460b14987f052fbc868256db4d8b76b40600be71fc23aaa629aa28cf"

  url "https://github.com/aayushxr/passbook/releases/download/v#{version}/passbook-#{version}.zip"
  name "passbook"
  desc "MCP server and API for your bank transactions, made from bank texts"
  homepage "https://github.com/aayushxr/passbook"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "passbook.app"
  binary "#{appdir}/passbook.app/Contents/Helpers/passbook"

  uninstall quit: "io.github.aayushxr.passbook.app"

  zap launchctl: [
        "io.github.aayushxr.passbook.collect",
        "io.github.aayushxr.passbook.serve",
        "io.github.aayushxr.passbook.tunnel",
      ],
      trash:     "~/Library/Preferences/io.github.aayushxr.passbook.app.plist"

  caveats <<~EOS
    To start reading your bank's texts, run `passbook setup` or open the app.

    Before you uninstall the cask, run `passbook uninstall` to remove the background jobs.
    Your ledger stays in ~/Library/Application Support/passbook.
  EOS
end
