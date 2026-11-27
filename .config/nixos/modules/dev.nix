{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    unstable.neovim
    lua-language-server
    stylua
    tmux
    tree-sitter
    gcc
    direnv
    unstable.alejandra
    nixd
  ];
}
