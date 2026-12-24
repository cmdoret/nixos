{
  host,
  config,
  pkgs,
  ...
}: {
  imports = [
    ./zshrc-personal.nix
  ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    historySubstringSearch = {
      enable = true;
      # oh-my-zsh enables application mode, where arrows send ^[O instead of ^[[
      searchUpKey = ["^[[A" "^[OA"];
      searchDownKey = ["^[[B" "^[OB"];
    };
    dotDir = "${config.xdg.configHome}/zsh";
    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
      }
    ];

    oh-my-zsh = {
      enable = true;
      plugins = ["direnv" "vi-mode"];
    };

    initContent = ''
      # Don't pre-fill fzf with the path prefix: carapace lists bare file names,
      zstyle ':fzf-tab:*' query-string prefix first

      if [ -f $HOME/.config/zsh/.zshrc-personal ]; then
        source $HOME/.config/zsh/.zshrc-personal
      fi
    '';

    shellAliases = {
      c = "clear";
      cat = "bat";
      dev = "f() {nix develop --accept-flake-config --no-pure-eval ~/.config/nixos/dev-shells#$1 --command zsh;};f";
      fr = "nh os switch --hostname ${host}";
      fu = "nh os switch --hostname ${host} --update";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gs = "git status";
      k = "kubectl";
      kg = "kubectl get";
      ka = "kubectl apply";
      la = "eza --icons -lah --group-directories-first -1";
      ll = "eza --icons -lh --group-directories-first -1 --no-user --long";
      ls = "eza --icons --group-directories-first -1";
      man = "batman";
      mp4-shrink = "f() {ffmpeg -i \"$1\" -vcodec libx265 -crf 28 \"$2\";};f";
      ncg = "nix-collect-garbage --delete-old && sudo nix-collect-garbage -d && sudo /run/current-system/bin/switch-to-configuration boot";
      sv = "sudo nvim";
      tree = "eza --icons --tree --group-directories-first";
      v = "nvim";
    };
  };

  programs.carapace = {
    enable = true;
    enableBashIntegration = false;
    # Reuse completions from other shells when carapace has nothing
    environment.CARAPACE_BRIDGES = "zsh,bash";
    # carapace can't complete arguments of module recipes (mod::recipe)
    environment.CARAPACE_EXCLUDES = "just";
  };
}
