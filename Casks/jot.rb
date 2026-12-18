cask "jot" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "6aeda82f9388ca227c5326cb6ba31758a486f80992cc423e249eb1214e0afa18",
         intel: "8645963e673037f382eb337eb20af15653d0cf25de02bbf657aecf47cb6a87e3"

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
