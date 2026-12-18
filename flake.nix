{
	description = "main flake";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

		home-manager = {
			url = "github:nix-community/home-manager";	
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, ... }: {
		nixosConfigurations.cirner = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			modules = [
				./machines/cirner
                ./modules/packages.nix
			];
		};

		# Extra machine config goes here
	};
}
