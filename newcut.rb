# frozen_string_literal: true

class Newcut < Formula
  desc "Know which albums you have, which you don't, and what's new from the " \
       "artists in your music library."
  homepage "https://github.com/fnando/newcut"
  version "0.0.7"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/fnando/newcut/releases/download/v#{version}/newcut-aarch64-apple-darwin.tar.gz"
    sha256 "bc1a310df035969eec47dfb9b83708076228fedbdbdcae7a8b16f46c3b3966a4"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/fnando/newcut/releases/download/v#{version}/newcut-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "bd94cd4a41f3b76bc2755bc42a795c7cff23f98123dacc478f4fc6b3b83ae30e"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/fnando/newcut/releases/download/v#{version}/newcut-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "7e47eeff01ad05ebc7e984b25e80552cab5f9827d8a02f8444da950e6f9b44d4"
  end

  def install
    bin.install "newcut"
  end

  test do
    system "#{bin}/newcut", "--version"
  end
end
