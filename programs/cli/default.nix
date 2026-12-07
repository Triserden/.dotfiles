{ pkgs, ... }: {
  imports = [
    ../foot.nix
    #./nvim.nix 
  ];

  fonts.packages = with pkgs; [
    jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    liberation_ttf
  ];

  environment.systemPackages = with pkgs; [ btop bat eza caligula ];
}
