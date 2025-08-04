{
  inputs.nixpkgs.url = github:NixOS/nixpkgs/nixos-unstable;
  
  outputs = {self, nixpkgs}: 
    let 
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
      nixpkgsFor = forAllSystems(system: import nixpkgs {
        inherit system;
      });
    in {
      devShells = forAllSystems (system: 
        let 
          pkgs = nixpkgsFor.${system};
        in {
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
              jdk21
            ];
            shellHook = ''
              export PS1='[$PWD]\n❄ '
            '';
          };
        });
    };
}
