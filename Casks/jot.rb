cask "jot" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "40c15f98fe8a5328488d74b7a23f534b447a39a676dbd9c1d0759bb27079cefb",
         intel: "1d34514476927231cdf6ef9d62400fb23e61c09a1c6365253859d2eb523bdc0b"

  url "https://github.com/benshanahan1/jot/releases/download/v#{version}/jot_#{version}_#{arch}.dmg"
  name "jot"
  desc "Lightweight Markdown editor with inline Mermaid diagrams"
  homepage "https://github.com/benshanahan1/jot"

  app "jot.app"
  command_wrapper "jot", content: <<~SH
    #!/bin/bash
    app="#{appdir}/jot.app"
    # Shared by the standalone installer and Homebrew. Both set $app before this block.
    if [[ ! -x "$app" ]]; then
      echo "${0##*/} cannot launch $app. Reinstall jot to restore the app." >&2
      exit 1
    fi

    # Finder launches the app from /. Absolute paths also protect leading dashes.
    all_exist=1
    for arg do
      shift
      [[ "$arg" == /* ]] || arg=$PWD/$arg
      [[ -e "$arg" ]] || all_exist=0
      set -- "$@" "$arg"
    done

    if [[ "$app" != *.app ]]; then
      "$app" "$@" >/dev/null 2>&1 &
    elif [[ "$all_exist" == 1 ]]; then
      exec open -a "$app" "$@"
    else
      # Finder rejects missing files. A fresh process forwards them to the running instance.
      exec open -n -a "$app" --args "$@"
    fi
  SH

  caveats <<~EOS
    This build is not notarized by Apple. macOS may block the first launch.
    Run 'type -a jot' if another command takes precedence over Homebrew's jot.
  EOS
end
