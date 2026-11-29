{config, ...}: {
  homebrew = {
    enable = true;

    extraConfig = ''
      # The installed linker cannot read the macOS 27 SDK; use the matching SDK for Go builds.
      ENV["SDKROOT"] = "/Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk"
    '';

    brews = [
      "bettercap"
      "gnupg"
      "pinentry-mac"
      "go"
      "pnpm"
      "handbrake"
      "paperjam"
      "gnu-sed"
      "php"
      "gitpod-io/tap/ona"
      "rust-analyzer"
    ];

    goPackages = [
      "github.com/filiptronicek/bruh"
      "github.com/mattn/bsky"
      "github.com/bufbuild/buf/cmd/buf"
      "github.com/go-delve/delve/cmd/dlv"
      "github.com/tantalor93/dnspyre/v2"
      "github.com/golangci/golangci-lint/cmd/golangci-lint"
      "golang.org/x/tools/gopls"
      "github.com/mitranim/gow"
      "github.com/fullstorydev/grpcurl/cmd/grpcurl"
      "github.com/interclip/iclip"
      "github.com/tdewolff/minify/v2/cmd/minify"
      "go.uber.org/mock/mockgen"
      "github.com/csweichel/oci-tool"
      "connectrpc.com/connect/cmd/protoc-gen-connect-go"
      "github.com/sudorandom/protoc-gen-connect-openapi"
      "google.golang.org/protobuf/cmd/protoc-gen-go"
      "google.golang.org/grpc/cmd/protoc-gen-go-grpc"
      "github.com/bufbuild/protoschema-plugins/cmd/protoc-gen-jsonschema"
      "github.com/boyter/scc/v3"
      "honnef.co/go/tools/cmd/staticcheck"
    ];

    casks = [
      "secretive" # Secure Enclave Git signing with Touch ID
      "figma"
      "loom"
      "raycast"
      "abue-ammar/tinycast/tinycast"
      "alcove"
      "tailscale-app"
      "bitwarden"
      "linear"
      "github"
      "jetbrains-toolbox"

      "ukelele"
      "karabiner-elements"
      "stats"
      "shottr"
      "cleanshot"
      "rustdesk"
      "wireshark-app"

      "xykong/tap/flux-markdown" # markdown rendering for QuickLook
      "hammerspoon" # Declarative Hyper shortcuts and window management
      "typewhisper/tap/typewhisper" # STT

      "blender"
      "thunderbird"
      "zotero"
      "pdfcraft"
      "affinity"
      "microsoft-openjdk@21"
      "omnissa-horizon-client"
      "cyberduck"
      "nextcloud"

      "vlc"
      "handbrake-app"
      "kodi"

      "swiftdefaultappsprefpane"
      "meetingbar"

      "lunar-client"
      "whisky"
      "steam"

      "zed"
      "visual-studio-code"
      "vscodium"
      "cursor"

      "claude"
      "codex"
      "chatgpt"

      "utm"

      "session"
      "signal"
      "telegram"

      "microsoft-powerpoint"
      "microsoft-word"

      "discord"
      "slack"
      "parsec"
      "obs"
      "obsidian"
      "ollama-app"
      "macfuse"
      "veracrypt"

      "tor-browser"
      "arc"
      "brave-browser"
      "firefox@developer-edition"
      "ungoogled-chromium"
      "zen"
    ];

    onActivation = {
      # autoUpdate = true; # these two somehow break upgrading the go packages listed above.
      # upgrade = true;
      cleanup = "zap";
    };
  };

  system.activationScripts.postActivation.text = ''
    # Homebrew bundle cleanup removes unmanaged packages; this prunes cached downloads.
    if [ -x "${config.homebrew.prefix}/bin/brew" ]; then
      echo >&2 "Homebrew cache cleanup..."
      PATH="${config.homebrew.prefix}/bin:$PATH" \
        sudo \
          --preserve-env=PATH \
          --user=${config.homebrew.user} \
          --set-home \
          brew cleanup --prune=all -s || \
            echo >&2 "Warning: Homebrew cache cleanup failed; continuing activation."
    fi
  '';
}
