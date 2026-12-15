_: {
  programs = {
    starship = {
      enable = true;
      settings = {
        # Place the worktree marker between the directory and Git modules.
        format = "$username$hostname$localip$shlvl$singularity$kubernetes$nats$directory\${custom.worktree}$all";
        custom.worktree = {
          require_repo = true;
          shell = ["sh"];
          when = ''test -f "$(git rev-parse --git-path commondir)"'';
          format = "\n[worktree]($style) ";
          style = "bold cyan";
        };
        gcloud.disabled = true;
        git_status = {
          ahead = "⇡\${count}";
          diverged = "⇕⇡\${ahead_count}⇣\${behind_count}";
          behind = "⇣\${count}";
        };
        kubernetes.disabled = false;
      };
    };
  };
}
