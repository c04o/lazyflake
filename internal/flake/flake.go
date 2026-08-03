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
  };
}
`

// checks if `flake.nix` is present in the current working directory
func Exists() (bool, error) {
	_, err := os.Stat("flake.nix")
	// if found, true
	if err == nil {
		return true, nil
	}
	if errors.Is(err, os.ErrNotExist) {
		return false, nil
	}
	return false, err
}

// CreateDefault writes the boilerplate `flake.nix` to disk
func CreateDefault() error {
	return os.WriteFile("flake.nix", []byte(DefaultTemplate), 0644)
}
