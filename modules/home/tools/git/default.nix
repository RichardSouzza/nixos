{ lib, pkgs, ... }:

let
  allowedSignersFile = "~/.ssh/allowed_signers";
  signingkey = "~/.ssh/id_ed25519_signing.pub";

in
{
  programs = {
    delta = {
      enable = true;
    };

    difftastic = {
      enable = true;

      git = {
        enable = true;
        mode = "difftool";
      };

      options = {
        background = "dark";
        display = "side-by-side-show-both";
      };
    };

    gh.enable = true;

    git = {
      enable = true;

      settings = {

        user = {
          name = "Richard Souza";
          email = "souzza.richard25@gmail.com";
          signingkey = signingkey;
        };

        commit = {
          gpgsign = true;
        };
        core = {
          autocrlf = "input";
          editor = "nvim";
          filemode = false;
        };
        diff = {
          algorithm = "histogram";
        };
        difftool = {
          prompt = false;
        };
        gpg = {
          format = "ssh";
          ssh.allowedSignersFile = allowedSignersFile;
        };
        init = {
          defaultBranch = "master";
        };
        merge = {
          tool = "nvimdiff2";
        };
        pager = {
          difftool = true;
        };
        push = {
          autoSetupRemote = true;
        };
        tag = {
          gpgSign = true;
        };
      };
    };
  };

  home.activation.setAllowedSigners =
    lib.hm.dag.entryAfter [ "installPackages" ] ''
      echo "$(${pkgs.git}/bin/git config --get user.email) namespaces=\"git\" $(cat ${signingkey})" > ${allowedSignersFile}
    '';
}
