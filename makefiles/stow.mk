stow-package:
	@read -p "Package to stow (shell): " package; \
	package=$${package:-shell}; \
	cd packages && stow -R -t $(HOME) $$package


stow-package-adopt:
	@read -p "Package to stow (shell): " package; \
	package=$${package:-shell}; \
	cd packages && stow -R -t $(HOME) --adopt $$package
