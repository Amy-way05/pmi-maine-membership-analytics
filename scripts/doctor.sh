#!/usr/bin/env sh
set -eu

required_files="
README.md
CONTRIBUTING.md
CODE_OF_CONDUCT.md
SECURITY.md
CHANGELOG.md
LICENSE
.editorconfig
.gitattributes
.gitignore
.github/pull_request_template.md
.github/workflows/repo-health.yml
docs/ARCHITECTURE.md
docs/ROADMAP.md
"

missing=0

printf "Repository health check\n"
printf "=======================\n"

for file in $required_files; do
  if [ -f "$file" ]; then
    printf "ok   %s\n" "$file"
  else
    printf "miss %s\n" "$file"
    missing=1
  fi
done

if [ "$missing" -ne 0 ]; then
  printf "\nHealth check failed: required files are missing.\n"
  exit 1
fi

printf "\nAll essentials are present.\n"
