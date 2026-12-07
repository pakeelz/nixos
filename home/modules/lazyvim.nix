{ inputs, pkgs, ... }:

{
  imports = [
    inputs.lazyvim.homeManagerModules.default
  ];

  programs.lazyvim = {
    enable = true;

    extras = {
      lang = {
        rust = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        toml.enable = true;
        nix = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
      };
    };

    extraPackages = with pkgs; [
      # Rust
      rustc
      cargo
      rustfmt
      clippy
      rust-analyzer

      # Bash
      bash-language-server
      shellcheck
      shfmt

      # Nix
      nil
      nixfmt
      statix
    ];

    config = {
      options = ''
        vim.opt.relativenumber = true
        vim.opt.wrap = true
      '';
    };

    plugins = {
      bash = ''
        return {
          {
            "neovim/nvim-lspconfig",
            opts = {
              servers = {
                bashls = {},
              },
            },
          },
          {
            "stevearc/conform.nvim",
            opts = {
              formatters_by_ft = {
                sh = { "shfmt" },
                bash = { "shfmt" },
              },
            },
          },
        }
      '';

      colorscheme = ''
        return {
          {
            "nyoom-engineering/oxocarbon.nvim",
            build = false,
          },
          {
            "LazyVim/LazyVim",
            opts = {
              colorscheme = "oxocarbon",
            },
          },
        }
      '';
    };
  };
}
