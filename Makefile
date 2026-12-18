.PHONY: switch update check

switch:
	home-manager switch --impure --flake .#ideapad

# Use the gh login's token when there is one: unauthenticated GitHub API
# calls are capped at 60 an hour per IP address.
GH_TOKEN_OPT = $(shell t=$$(gh auth token 2>/dev/null) && echo "--option access-tokens github.com=$$t")

update:
	@echo "nix flake update"
	@nix flake update $(GH_TOKEN_OPT)

check:
	nix build .#homeConfigurations.ideapad.activationPackage --no-link --impure
