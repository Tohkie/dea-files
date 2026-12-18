{upkgs, ...}: {
  # ======================
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  # nixos-rebuild switch --use-remote-sudo
  # ======================
  # Update packages?:
  # sudo nix-channel --update
  # sudo nixos-rebuild switch
  # ======================
  # sudo nixos-rebuild switch --flake .
  environment.systemPackages = with upkgs; [
    # CLI tools
    git
    lazygit
    wget
    unzip
    p7zip
    rofi
    kitty # terminal
    yazi # terminal file explorer
    starship # shell customizer
    tree
    btop-cuda # system monitoring
    magic-wormhole # e2ee file transfer
    chawan # tui browser cha <url>
    shellcheck # sh warning
    calcure # calendar app TODO: remove & fork calendar.vim
    
    # fonts
    nerd-fonts.droid-sans-mono

    # editors
    vscode

    # languages
    gcc
    gdb
    glibc.static
    python3
    nixfmt

    # window management
    wayland
    waywall
    pipewire               # audio
    waybar                 # bar
    noctalia               # desktop shell
    awww                   # wallpaper daemon
    xdg-desktop-portal-wlr # wlr display + screenshare
    slurp                  # cropping screenshots
    dunst                  # notification daemon
    libnotify              # notification lib
    wl-clipboard           # clipboard obv
    wlsunset               # gamma for day/night cycles
    playerctl              # media players 
    grim                   # image clipboard

    # programs 
    vivaldi # TODO: switch to zen later
    vesktop # discord-canary
    equibop # equibop 3.1.7
    element-desktop # element 4 matrix
    monophony # yt music tryout
    syncplay
    qbittorrent
    libreoffice-qt # libreoffice
    notepad-next # notepad++
    thunderbird
    # notepadqq # TODO: which is better?
    sqlitebrowser
    bottles # windows emulation
    steamWithMillennium # millennium overlays

    # dependencies 
    libsForQt5.qtbase # vivaldi + others
    libsForQt5.qtstyleplugin-kvantum # libs for Qt5
    libsForQt5.qt5ct
    qt5.qtbase

    hunspell # spellcheck for libreoffice
    hunspellDicts.uk_UA
    hunspellDicts.th_TH
    openjdk

    ffmpeg-full # mpv + syncplay
    yt-dlp
    footage
    constrict
  ];
}
