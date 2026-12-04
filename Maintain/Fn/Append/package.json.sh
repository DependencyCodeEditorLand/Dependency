#!/usr/bin/env sh

\pwd

Current=$(\cd -- "$(\dirname -- "$0")" >/dev/null 2>&1 && \pwd)

# shellcheck disable=SC1091
. "$Current/../Cache.sh"

Fn

Package="$Current/../../../../package.json"

# shellcheck disable=SC2154
Slug="$Owner/$Name"

jq -S --tab ".keywords += [ \"codeeditorland\", \"land\", \"playform\"] | . * {
	\"homepage\": \"https://GitHub.Com/$Slug#readme\",
	\"bugs\": {
		\"url\": \"https://GitHub.Com/$Slug/issues\"
	},
	\"repository\": {
		\"type\": \"git\",
		\"url\": \"git+https://github.com/$Slug.git\"
	},
	\"version\": \"0.0.1\",
	\"license\": \"SEE LICENSE IN LICENSE\",
	\"type\": \"module\",
	\"private\": false,
	\"publishConfig\": {
		\"access\": \"public\"
	},
	\"author\": {
		\"name\": \"Source 🖋️ Open 👐🏻\",
		\"email\": \"Source/Open@Editor.Land\",
		\"url\": \"https://Editor.Land\"
	},
	\"scripts\": {
		\"prepublishOnly\": \"Build 'Source/**/*.ts'\"
	},
	\"devDependencies\": {
		\"@playform/build\": \"$(jq -r '.devDependencies["@playform/build"]' "$Package")\"
	}
}" package.json >|package.json.tmp

\mv package.json.tmp package.json

# sort-package-json
