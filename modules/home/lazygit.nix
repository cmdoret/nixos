{pkgs, ...}:
{
  programs.lazygit = {
    enable = true;
    settings.git.diffRenderers = [
      {
        command = "${pkgs.delta}/bin/delta --dark --paging=never";
      }
    ];
  };

  home.packages = [
    pkgs.delta
  ];
}
