{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        # Core
        git
        stow
        neovim
        tmux

        # Apps 
        exegol
        firefox
        librewolf

        # CLI tools
        curl 
        claude-code

        # Language servers and formatters (neovim)
        lua-language-server
        typescript-language-server
        vscode-langservers-extracted
        pyright
        jdt-language-server
        stylua
        prettier

        # lazy.vim plugins for compiling
        gcc
        gnumake
        tree-sitter
    ]; 

    fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

    environment.variables.EDITOR = "nvim";
}
