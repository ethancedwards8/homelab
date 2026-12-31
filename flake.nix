{
  description = "Ethan's Homelab";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };

  outputs = inputs@{ self, nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
    in
    {
      devShell = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        with pkgs;
        mkShell {
          buildInputs = [
            git
            nixfmt

            oci-cli

            (opentofu.withPlugins (p: with p; [
              cloudflare_cloudflare
              oracle_oci
            ]))

            kubectl
            kubernetes-helm
            fluxcd
            k9s
            cilium-cli
          ];
        }
      );
    };
}
