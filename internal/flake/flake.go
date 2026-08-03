package flake

import (
	"errors"
	"os"
)

// DefaultTemplate is the minimal valid Nix flake boilerplate
const DefaultTemplate = `{
  description = "My new Nix flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: {
    # Add outputs here
  };
}
`
