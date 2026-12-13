{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    neovim
    lua-language-server
    stylua
    tmux
    tree-sitter
    gcc
    direnv
    alejandra
    nixd
  ];
}
