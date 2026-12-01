# frozen_string_literal: true

class Newcut < Formula
  desc "Know which albums you have, which you don't, and what's new from the " \
       "artists in your music library."
  homepage "https://github.com/fnando/newcut"
  version "0.0.6"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/fnando/newcut/releases/download/v#{version}/newcut-aarch64-apple-darwin.tar.gz"
    sha256 "94022f9a5341a504ef29795d03274863a57f44f0ec0449d4de31463b36eb3d8b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/fnando/newcut/releases/download/v#{version}/newcut-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2c928ee45901e9066a607656e0c692d92971c6c3cbcd16e1f9eff4fe3130b8d7"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/fnando/newcut/releases/download/v#{version}/newcut-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "daa22edf09bf045fab6f0840c6e8e72be8e30336acb34c9ec82a8c96aa435bc9"
  end

  def install
    bin.install "newcut"
  end

  test do
    system "#{bin}/newcut", "--version"
  end
end
