{ pkgs, ... }:
let
  pname = "openchamber";
  version = "2.11.0";

  src = pkgs.fetchurl {
    url = "https://github.com/openchamber/openchamber/releases/download/v${version}/OpenChamber-${version}-linux-x86_64.AppImage";
    hash = "sha256-rKfJvvOYWoeSN2yLfsO+TjLRnW0rPx+H/Wy3V9ZHBWU=";
  };
  appimageContents = pkgs.appimageTools.extract { inherit pname version src; };
in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;
  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/openchamber.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/openchamber.desktop \
      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';

  extraBwrapArgs = [
    "--bind-try /etc/nixos/ /etc/nixos/"
  ];

  # vscode likes to kill the parent so that the
  # gui application isn't attached to the terminal session
  # dieWithParent = false;

  extraPkgs =
    pkgs: with pkgs; [
      # unzip
      # autoPatchelfHook
      # asar
      # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
      # (buildPackages.wrapGAppsHook.override {inherit (buildPackages) makeWrapper;})
    ];
}
