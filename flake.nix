{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: 
    let
      pyrmcmon = pkgs.python3Packages.buildPythonPackage rec {
        name = "pyrmcmon";
        version = "0.5.12";
        src = ./.;

        pyproject = true;

        meta.mainProgram = "pyrmcmon";

        build-system = [
          pkgs.python3Packages.uv-build
        ];

        dependencies = with pkgs.python3Packages; [
          matplotlib
          pandas
          pyqt6
          pyqtgraph
        ];
      };
    in
      {

      default = pyrmcmon;
    }) inputs.nixpkgs.legacyPackages;
  };
}
