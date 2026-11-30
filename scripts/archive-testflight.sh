#!/usr/bin/env bash
#
# Archive a Release build and export an .ipa on this Mac. It does not upload.
#
#   scripts/archive-testflight.sh
#
# What it does, in order:
#   1. xcodegen generate
#   2. scripts/verify.sh (the gate; --ci unless SN_SIM is set)
#   3. xcodebuild archive, Release, generic iOS device
#   4. xcodebuild -exportArchive to .build/export, using a temporary copy of
#      Config/ExportOptions.plist
#
# It never calls altool, notarytool or Transporter, and the export plist
# keeps destination = export. The last lines tell you how to upload by hand.
#
# The team id is read from Config/Local.xcconfig (gitignored) and written only
# into .build/, which is also gitignored. Config/ExportOptions.plist stays
# with the placeholder TEAM_ID. Do not put a real team id in that file.
#
# Build numbers live in project.yml (CURRENT_PROJECT_VERSION). This script
# does not change them. See docs/lanzamiento/TESTFLIGHT.md.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

PLIST_SRC="Config/ExportOptions.plist"
LOCAL_XCCONFIG="Config/Local.xcconfig"
EXAMPLE_TEAM="ABCDE12345"
PLACEHOLDER="TEAM_ID"
ARCHIVE=".build/SleepNoise.xcarchive"
EXPORT_DIR=".build/export"
RESOLVED=".build/ExportOptions.resolved.plist"
LAST_BUILD=".build/last-archived-build"
PROJECT="SleepNoise.xcodeproj"
SCHEME="SleepNoise"

say() { printf '%s\n' "$*"; }

fail() {
    say "ARCHIVE FAIL · $1"
    exit 1
}

cleanup() {
    rm -f "$RESOLVED"
}
trap cleanup EXIT

if [[ ! -f "$PLIST_SRC" ]]; then
    fail "falta $PLIST_SRC"
fi
if ! grep -q "<string>${PLACEHOLDER}</string>" "$PLIST_SRC"; then
    fail "$PLIST_SRC tiene que conservar el marcador ${PLACEHOLDER}. No escribas un identificador de equipo real en este repositorio público"
fi

if [[ ! -f "$LOCAL_XCCONFIG" ]]; then
    fail "falta $LOCAL_XCCONFIG. Cópialo desde Config/Local.xcconfig.example y pon tu identificador de equipo solo ahí (GUIA.md §2). Ese fichero no se sube"
fi

team=""
while IFS= read -r line || [[ -n "$line" ]]; do
    case "$line" in
        ""|//*) continue ;;
    esac
    case "$line" in
        DEVELOPMENT_TEAM*=*)
            team="${line#*=}"
            team="${team#"${team%%[![:space:]]*}"}"
            team="${team%"${team##*[![:space:]]}"}"
            ;;
    esac
done < "$LOCAL_XCCONFIG"

if [[ -z "$team" ]]; then
    fail "$LOCAL_XCCONFIG no tiene DEVELOPMENT_TEAM"
fi
if [[ "$team" == "$EXAMPLE_TEAM" ]]; then
    fail "DEVELOPMENT_TEAM sigue siendo el ejemplo de Local.xcconfig.example. Sustitúyelo en el fichero local, no en Git"
fi
if [[ ! "$team" =~ ^[A-Z0-9]{10}$ ]]; then
    fail "DEVELOPMENT_TEAM en el fichero local no tiene la forma de diez caracteres. No se imprime aquí"
fi

if ! command -v xcodegen >/dev/null 2>&1; then
    fail "xcodegen no está instalado (brew install xcodegen)"
fi
if ! command -v xcodebuild >/dev/null 2>&1; then
    fail "xcodebuild no está. Este script es para el Mac con Xcode"
fi

if ! git diff --quiet -- project.yml || ! git diff --cached --quiet -- project.yml; then
    fail "project.yml tiene cambios sin commit. El número de build se cambia ahí, se hace commit y luego se archiva. Este script no lo sube"
fi

marketing="$(sed -n 's/^    MARKETING_VERSION: "\([^"]*\)"$/\1/p' project.yml)"
build="$(sed -n 's/^    CURRENT_PROJECT_VERSION: "\([0-9][0-9]*\)"$/\1/p' project.yml)"
if [[ -z "$marketing" || -z "$build" ]]; then
    fail "no se leen MARKETING_VERSION o CURRENT_PROJECT_VERSION en project.yml"
fi

if [[ -f "$LAST_BUILD" && "$(cat "$LAST_BUILD")" == "$build" ]]; then
    fail "el build ${build} ya se archivó en este Mac. Sube CURRENT_PROJECT_VERSION en project.yml (entero mayor), haz commit y vuelve a lanzar el script. MARKETING_VERSION se queda en ${marketing} para la 1.0"
fi

say "archive: versión ${marketing}, build ${build}"
say "archive: la próxima subida a App Store Connect necesita un CURRENT_PROJECT_VERSION mayor. Este script no lo cambia y no sube nada."

say "archive: xcodegen generate"
xcodegen generate

if [[ -n "${SN_SIM:-}" ]]; then
    say "archive: scripts/verify.sh (SN_SIM=${SN_SIM})"
    scripts/verify.sh
else
    say "archive: scripts/verify.sh --ci"
    scripts/verify.sh --ci
fi

rm -rf "$ARCHIVE"
say "archive: xcodebuild archive (Release)"
xcodebuild \
    -project "$PROJECT" \
    -scheme "$SCHEME" \
    -configuration Release \
    -destination 'generic/platform=iOS' \
    -archivePath "$ARCHIVE" \
    archive

mkdir -p .build
sed "s|<string>${PLACEHOLDER}</string>|<string>${team}</string>|" \
    "$PLIST_SRC" > "$RESOLVED"

rm -rf "$EXPORT_DIR"
say "archive: xcodebuild -exportArchive (local, sin subir)"
xcodebuild \
    -exportArchive \
    -archivePath "$ARCHIVE" \
    -exportPath "$EXPORT_DIR" \
    -exportOptionsPlist "$RESOLVED"

shopt -s nullglob
ipas=("$EXPORT_DIR"/*.ipa)
shopt -u nullglob
if [[ ${#ipas[@]} -eq 0 ]]; then
    fail "la exportación no dejó un .ipa en ${EXPORT_DIR}"
fi
ipa="${ipas[0]}"

printf '%s\n' "$build" > "$LAST_BUILD"

say ""
say "ARCHIVE OK · ${ipa}"
say "No se ha subido nada a Apple."
say "Para subirlo tú, en este Mac:"
say "  1. Abre el archivo ${ARCHIVE} en Xcode (Window, Organizer) y pulsa Distribute App."
say "     Elige App Store Connect y Upload. O abre Transporter y arrastra el .ipa."
say "  2. No hace falta ningún comando de este repositorio: este script se detiene aquí."
say "El número archivado es el build ${build}. Antes del siguiente archivo, súbelo en project.yml."
