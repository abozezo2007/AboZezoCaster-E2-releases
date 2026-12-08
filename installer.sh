#!/bin/sh
# Abo Zezo Caster E2 - installer (OpenATV)
IPK_URL="https://raw.githubusercontent.com/abozezo2007/AboZezoCaster-E2-releases/main/phonecast-v1.2.19.ipk"
EXPECTED_SHA256="e86e94b066c7d52fbc5050e1e62f469bfd95b7f994347bd75032676a13d0c3b2"
cd /tmp || exit 1
echo "Downloading Abo Zezo Caster E2..."
wget -q "$IPK_URL" -O phonecast.ipk || curl -sL "$IPK_URL" -o phonecast.ipk
[ -s phonecast.ipk ] || { echo "Download failed"; exit 1; }
[ "$(sha256sum phonecast.ipk | cut -d' ' -f1)" = "$EXPECTED_SHA256" ] || { echo "Checksum mismatch"; rm -f phonecast.ipk; exit 1; }
opkg install --force-overwrite /tmp/phonecast.ipk && rm -f /tmp/phonecast.ipk && echo "Restarting Enigma2..." && init 4 && sleep 2 && init 3
