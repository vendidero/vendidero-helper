#!/bin/sh

# Updates the POT file and the PO/MO files (i18n/vendidero-helper-{locale}.po) of the helper.
#
# Host plugins bundling the helper as a package (e.g. Germanized Pro, Shiptastic Pro) replace the text domain with their
# own text domain and merge these PO files into their own translation files, the translations of the helper taking precedence.
#
# Requires wp-cli and gettext (msgmerge, msgfmt).

# Output colorized strings
output() {
	echo "$(tput setaf "$1")$2$(tput sgr0)"
}

TEXT_DOMAIN="vendidero-helper"
LANGUAGES_DIR="./i18n"
LOCALES="de_DE de_DE_formal"

wp i18n make-pot ./ "$LANGUAGES_DIR/$TEXT_DOMAIN.pot" --domain="$TEXT_DOMAIN" --exclude="assets/,release/,node_modules/,vendor/" || exit 1

for LOCALE in $LOCALES; do
	PO="$LANGUAGES_DIR/$TEXT_DOMAIN-$LOCALE.po"

	msgmerge --quiet --update --backup=none "$PO" "$LANGUAGES_DIR/$TEXT_DOMAIN.pot" || exit 1
	msgfmt -o "$LANGUAGES_DIR/$TEXT_DOMAIN-$LOCALE.mo" "$PO" || exit 1
done

output 2 "Done! You may now translate the PO files (and compile the MO files afterwards)."
