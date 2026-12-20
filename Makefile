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

.PHONY: check-rendered-template
check-rendered-template:
	./ci/check-rendered-template.sh $(PROJECT_TYPE) $(USES_GIT)

.PHONY: check-shell-linting
check-shell-linting:
	shellcheck ci/*.sh

.PHONY: check-scripts-permissions
check-scripts-permissions:
	./ci/check-scripts-permissions.sh

.PHONY: check-common-files
check-common-files:
	./ci/check-common-files.sh
