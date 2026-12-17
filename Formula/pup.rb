# Unless explicitly stated otherwise all files in this repository are licensed
# under the Apache License Version 2.0.
# This product includes software developed at Datadog (https://www.datadoghq.com/).
# Copyright 2026-present Datadog, Inc.

class Pup < Formula
  desc "Go-based command-line wrapper for easy interaction with Datadog APIs"
  homepage "https://github.com/datadog-labs/pup"
  license "Apache-2.0"
  # Some 1.10.0 installs recorded their keg as version "64", which Homebrew
  # compares as newer than any 1.x release and so would never be upgraded.
  version_scheme 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.6/pup_3.2.6_Darwin_arm64.tar.gz"
      sha256 "7f515a5dc27f98cb45aca65767779daf0ee95159b1a283edcbd29c8960c2f42c"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.6/pup_3.2.6_Darwin_x86_64.tar.gz"
      sha256 "603a71a961f1d1fe1a68bfcb211afdbc311f0e38c7fb53b7a97841f4a4150c19"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DataDog/pup/releases/download/v3.2.6/pup_3.2.6_Linux_arm64.tar.gz"
      sha256 "4dad856ba2917f6db7ec9652e3e320361feaf3a3100ec74a4cf2fc2e12a0de93"
    else
      url "https://github.com/DataDog/pup/releases/download/v3.2.6/pup_3.2.6_Linux_x86_64.tar.gz"
      sha256 "76f48e1901ec955c3de2cefa357df83746839bcdb08c8b6aeab0ce20a316fa66"
    end
  end

  def install
    bin.install "pup"

    # `pup completions <shell>` prints a completion script generated from the
    # binary's own command tree, so the installed completions match the shipped
    # CLI exactly and are refreshed on every upgrade. Installed for the shells
    # Homebrew supports by default (bash, zsh, fish); `pup completions
    # <shell> --install` remains available for elvish/powershell and for an
    # auto-refreshing loader outside the keg.
    generate_completions_from_executable(bin/"pup", "completions")
  end

  test do
    assert_match "Datadog API CLI", shell_output("#{bin}/pup --help")

    assert_path_exists bash_completion/"pup"
    assert_path_exists zsh_completion/"_pup"
    assert_path_exists fish_completion/"pup.fish"
  end
end
