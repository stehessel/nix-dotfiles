_: {
  programs = {
    starship = {
      enable = true;
      settings = {
        custom.worktree = {
          require_repo = true;
          shell = ["sh"];
          when = ''test -f "$(git rev-parse --git-path commondir)"'';
          format = "[worktree]($style) ";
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
