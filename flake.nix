{
  description = "obs-kmscap - zero-copy KMS/DRM screen capture plugin for OBS Studio";

  outputs =
    args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      inherit (inputs.nixpkgs.lib) genAttrs;
      genSystems = genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      packages = genSystems (system: {
        default = inputs.nixpkgs.legacyPackages.${system}.callPackage ./nix/package.nix { };
      });
    };
}
