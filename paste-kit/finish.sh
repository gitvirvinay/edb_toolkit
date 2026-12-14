# edb_toolkit paste kit v3.3.1-1-gfc007c1 - finish. Paste this after all 9 parts.
D="${EDB_KIT_DIR:-$HOME/edb_kit}"
S=$(command -v sha256sum >/dev/null 2>&1 && echo sha256sum || echo "shasum -a 256")
dec() { base64 -d 2>/dev/null || base64 -D; }
(
  set -e
  cd "$D"
  i=1; while [ $i -le 9 ]; do f=$(printf 'part-%02d.b64' $i); [ -s "$f" ] || { echo "missing $f - paste that part first"; exit 1; }; i=$((i+1)); done
  cat part-*.b64 > kit.b64
  echo "f1c20165c92edd6efe9e155c6479a6a1920dab95ed1ea0cf832acef5b88fa15e  kit.b64" | $S -c - || { echo "parts do not add up to the right kit: an old part from another version may be in $D"; exit 1; }
  dec < kit.b64 > kit.tar.gz
  echo "61a186bcb09c32557a8524d8b52e7361522047bbe558d5a91f821d076e77e66c  kit.tar.gz" | $S -c -
  [ ! -e edb_toolkit ] || { echo "$D/edb_toolkit already exists - move it away first (mv edb_toolkit edb_toolkit.old)"; exit 1; }
  tar xzf kit.tar.gz
  echo; echo "edb_toolkit $(cat edb_toolkit/VERSION) is in $D/edb_toolkit"
  echo "Next: cd $D/edb_toolkit && sudo tools/install.sh"
) || echo "FINISH FAILED - read the message above"
