{pkgs, ...}: {
  imports = [
    ./languages/nix.nix
  ];

  programs.zed-editor = {
    enable = true;

    package =
      if pkgs.stdenv.hostPlatform.isLinux
      then pkgs.zed-editor-fhs
      else pkgs.zed-editor;

    extraPackages = with pkgs; [
      nerd-fonts.jetbrains-mono
    ];

    extensions = ["vercel-theme" "charmed-icons"];

    userSettings = builtins.fromJSON (builtins.readFile ./settings.json);
  };
}
