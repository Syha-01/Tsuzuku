{
  description = "Tsuzuku Atlas, anime on your computer";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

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
