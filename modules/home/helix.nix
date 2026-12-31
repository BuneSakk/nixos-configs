{...}: {
  programs.helix = {
    enable = true;
    settings = {
      theme = "noctalia";
    };
    languages.language = [
      {
        name = "rust";
        auto-format = true;
        formatter = {
          command = "rustfmt";
        };
      }
      {
        name = "nix";
        auto-format = true;
        formatter = {
          command = "alejandra";
        };
      }
    ];
  };
}
