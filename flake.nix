{
  description = "Tsuzuku Atlas, anime on your computer";

  # Not github:, which goes through GitHub's API and stops at its hourly limit (_garf13ld_).
  inputs.nixpkgs.url = "https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      tsuzuku-atlas = nixpkgs.legacyPackages.${system}.callPackage ./nix/tsuzuku-atlas.nix { };
    in
    {
      packages.${system} = { inherit tsuzuku-atlas; default = tsuzuku-atlas; };
      overlays.default = final: prev: { tsuzuku-atlas = final.callPackage ./nix/tsuzuku-atlas.nix { }; };
    };
}
