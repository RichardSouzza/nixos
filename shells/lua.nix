let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-unstable";
  pkgs = import nixpkgs { config = { allowUnfree = true; }; overlays = []; };

  # Since glibc 2.34, librt is part of libc and no longer exists as file, but
  # luasystem's rockspec still looks for it. One empty librt.a satisfies
  # luarocks check.
  fakeRt = pkgs.runCommand "fake-librt" { nativeBuildInputs = [ pkgs.binutils ]; } ''
    mkdir -p $out/lib
    ar rcs $out/lib/librt.a
  '';

  luarocksConfig = pkgs.writeText "luarocks-config.lua" ''
    variables = {
      RT_DIR = "${fakeRt}",
      RT_LIBDIR = "${fakeRt}/lib",
    }
  '';

in
pkgs.mkShell {
  packages = with pkgs; [
    curl
    git
    gnumake
    gnutar
    luajit
    luarocks
    steam-run
    unzip
    wget
  ];

  shellHook = ''
    export LUAROCKS_CONFIG=${luarocksConfig}
    export TMPDIR=/tmp
  '';
}
