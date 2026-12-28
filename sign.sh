#!/bin/bash
#
# MaxMCP Sign & Notarize Script (macOS, arm64)
#
# Signs the built external with a Developer ID Application certificate,
# submits it to Apple for notarization, and staples the ticket so it
# passes Gatekeeper on a clean Mac.
#
# Order matters: nested dylibs are signed first (inside-out), then the
# bundle. Max's own frameworks (MaxAudioAPI / JitterAPI) are referenced
# via @executable_path and provided by Max at runtime, so they are NOT
# bundled and NOT signed here.
#
# Prerequisites:
#   1. ./build.sh   (produces package/MaxMCP/externals/maxmcp.mxo)
#   2. A "Developer ID Application" certificate in your login keychain
#        security find-identity -v -p codesigning
#   3. Stored notarization credentials (one-time, see --setup-credentials)
#
# Usage:
#   ./sign.sh --setup-credentials [notarytool options]
#                                   # one-time: store Apple notary credentials
#   ./sign.sh                       # sign + notarize + staple
#   ./sign.sh --sign-only           # sign + verify, skip notarization
#
# Configuration (environment variables, all optional):
#   MAXMCP_SIGN_IDENTITY  Signing identity. Default: "Developer ID Application"
#                         (matches the only such cert; if you have more
#                          than one, set the 40-digit hash printed by
#                          `security find-identity -v -p codesigning`).
#   MAXMCP_NOTARY_PROFILE Keychain profile name for notarytool.
#                         Default: "MaxMCPNotary"
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MXO="$SCRIPT_DIR/package/MaxMCP/externals/maxmcp.mxo"
BUILD_DIR="$SCRIPT_DIR/build"
ZIP_PATH="$BUILD_DIR/maxmcp-notarize.zip"

SIGN_IDENTITY="${MAXMCP_SIGN_IDENTITY:-Developer ID Application}"
NOTARY_PROFILE="${MAXMCP_NOTARY_PROFILE:-MaxMCPNotary}"
# The Max SDK leaves CFBundleIdentifier as ".", which is invalid for
# notarization. Override it at signing time with a proper reverse-DNS id.
BUNDLE_ID="${MAXMCP_BUNDLE_ID:-com.signalcompose.maxmcp}"

# --- One-time credential setup -------------------------------------------
# Stores an App Store Connect API key (or Apple ID app-specific password)
# in the keychain under $NOTARY_PROFILE so notarytool can run unattended.
# Extra arguments are passed through to notarytool.
if [ "${1:-}" = "--setup-credentials" ]; then
    shift
    echo "Storing notarization credentials under profile: $NOTARY_PROFILE"
    echo "Any credentials not passed as arguments are prompted for. See:"
    echo "  xcrun notarytool store-credentials --help"
    echo ""
    xcrun notarytool store-credentials "$NOTARY_PROFILE" "$@"
    exit 0
fi

# Reject anything unrecognized, so a typo never triggers a notarization upload.
usage() {
    echo "Usage: $0 [--sign-only]"
    echo "       $0 --setup-credentials [notarytool options]"
}

SIGN_ONLY=false
for arg in "$@"; do
    case "$arg" in
        --sign-only) SIGN_ONLY=true ;;
        *)
            echo "Unknown argument: $arg"
            usage
            exit 1
            ;;
    esac
done

# --- Pre-flight checks ---------------------------------------------------
echo "=== MaxMCP Sign & Notarize ==="
echo ""

if [ ! -d "$MXO" ]; then
    echo "Error: $MXO not found. Run ./build.sh first."
    exit 1
fi

IDENTITIES="$(security find-identity -v -p codesigning | grep "Developer ID Application" || true)"
if [ -z "$IDENTITIES" ]; then
    echo "Error: No 'Developer ID Application' certificate found in keychain."
    echo "Check with: security find-identity -v -p codesigning"
    exit 1
fi
# Compare hashes, not lines or names: one certificate can be listed twice, and a
# renewed certificate has the same name as the old one.
if [ -z "${MAXMCP_SIGN_IDENTITY:-}" ] &&
    [ "$(echo "$IDENTITIES" | awk '{print $2}' | sort -u | wc -l)" -gt 1 ]; then
    echo "Error: More than one 'Developer ID Application' certificate found:"
    echo "$IDENTITIES"
    echo "Choose one by setting MAXMCP_SIGN_IDENTITY to its 40-digit hash."
    exit 1
fi
echo "[1/7] Signing identity: $SIGN_IDENTITY"

# --- Sign nested dylibs first (inside-out) -------------------------------
echo "[2/7] Signing bundled dylibs..."
for dylib in "$MXO"/Contents/Frameworks/*.dylib; do
    [ -e "$dylib" ] || continue
    chmod u+w "$dylib"   # Homebrew dylibs are installed read-only
    codesign --force --timestamp --options runtime \
        --sign "$SIGN_IDENTITY" "$dylib"
    echo "    signed: $(basename "$dylib")"
done

# --- Fix Info.plist identifier before signing -----------------------------
# The Max SDK's Info.plist.in leaves CFBundleIdentifier as "." (its
# @AUTHOR_DOMAIN@.@BUNDLE_IDENTIFIER@ template variables aren't resolved by
# the Makefile/Ninja generators). If we only override the identifier in the
# Code Directory via `codesign --identifier` and leave Info.plist as ".",
# the two disagree and Gatekeeper rejects the bundle at runtime with
# GatekeeperPolicyScanError -67018 "Code did not match any currently
# allowed policy", even though signing and notarization both succeed.
echo "[3/7] Fixing CFBundleIdentifier in Info.plist (identifier: $BUNDLE_ID)..."
/usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier $BUNDLE_ID" "$MXO/Contents/Info.plist"

# --- Sign the bundle (after its contents) --------------------------------
echo "[4/7] Signing bundle (identifier: $BUNDLE_ID)..."
codesign --force --timestamp --options runtime \
    --identifier "$BUNDLE_ID" \
    --sign "$SIGN_IDENTITY" "$MXO"

# --- Verify signature ----------------------------------------------------
echo "[5/7] Verifying signature..."
codesign --verify --strict --verbose=2 "$MXO"
echo "    OK"

if [ "$SIGN_ONLY" = true ]; then
    echo ""
    echo "=== Sign-only complete (notarization skipped) ==="
    exit 0
fi

# --- Notarize ------------------------------------------------------------
echo "[6/7] Notarizing (this may take a few minutes)..."
mkdir -p "$BUILD_DIR"
rm -f "$ZIP_PATH"
# notarytool requires an archive; zip the bundle preserving its top folder.
ditto -c -k --keepParent "$MXO" "$ZIP_PATH"
xcrun notarytool submit "$ZIP_PATH" \
    --keychain-profile "$NOTARY_PROFILE" \
    --wait

# --- Staple --------------------------------------------------------------
echo "[7/7] Stapling ticket..."
xcrun stapler staple "$MXO"
xcrun stapler validate "$MXO"

echo ""
echo "=== Sign & Notarize Complete ==="
echo "Signed, notarized, and stapled: $MXO"
echo ""
echo "Next: ./deploy.sh (local test) or build the distribution zip for submission."
echo "Tip: verify on a clean Mac after download (Gatekeeper / quarantine)."
