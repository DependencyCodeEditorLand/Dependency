#!/usr/bin/env sh

Current=$(\cd -- "$(\dirname -- "$0")" >/dev/null 2>&1 && \pwd)

_FN_DIR_="$Current/../Fn"
\export _FN_DIR_

# shellcheck disable=SC1091
. "$Current/../Fn/Argument.sh"

Fn "$@"

while IFS= \read -r Organization; do
	(
		while IFS= \read -r SubDependency; do
			(
				# shellcheck disable=SC2154
				SubName=$(\echo "$SubDependency" | \sed "s|${Organization}/||")
				\cd "$Folder/$SubName" || \exit

				if [ -d "Source" ]; then
					\mkdir -p src
					\cp -rf Source/* src/
					\rm -rf Source/
				fi

				\find . -type d \( -iname node_modules -o -iname .git \) -prune -false -o -name Source -type d -execdir sh -c 'mkdir -p src ; cp -rf Source/* src/ ; rm -rf Source/' \;

				\cd - || \exit
			) &
		done <<-EOF
			$SubDependency
		EOF

		\wait
	) &
done <<-EOF
	$Organization
EOF

\wait
