.PHONY: default
default:
	echo "Default target."

.PHONY: check-shell-formatting
check-shell-formatting:
	shfmt --simplify --diff ci/*.sh

.PHONY: check-yaml-formatting
check-yaml-formatting:
	yamlfmt -verbose -lint -dstar .github/workflows/*

.PHONY: fix-shell-formatting
fix-shell-formatting:
	shfmt --simplify --write ci/*.sh

.PHONY: fix-yaml-formatting
fix-yaml-formatting:
	yamlfmt -verbose -dstar .github/workflows/*

.PHONY: check-github-actions-workflows-linting
check-github-actions-workflows-linting:
	actionlint -verbose -color

.PHONY: check-basic-rendered-template
check-basic-rendered-template:
	./ci/check-rendered-template.sh basic

.PHONY: check-rust-rendered-template
check-rust-rendered-template:
	./ci/check-rendered-template.sh rust false

.PHONY: check-rust-uses-git-rendered-template
check-rust-uses-git-rendered-template:
	./ci/check-rendered-template.sh rust true

.PHONY: check-shell-linting
check-shell-linting:
	shellcheck ci/*.sh

.PHONY: check-scripts-permissions
check-scripts-permissions:
	./ci/check-scripts-permissions.sh

.PHONY: check-common-files
check-common-files:
	./ci/check-common-files.sh
