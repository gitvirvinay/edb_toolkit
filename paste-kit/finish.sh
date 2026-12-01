# edb_toolkit paste kit v3.3.0-2-g018977a - finish. Paste this after all 8 parts.
D="${EDB_KIT_DIR:-$HOME/edb_kit}"
S=$(command -v sha256sum >/dev/null 2>&1 && echo sha256sum || echo "shasum -a 256")
dec() { base64 -d 2>/dev/null || base64 -D; }
(
  set -e
  cd "$D"
  i=1; while [ $i -le 8 ]; do f=$(printf 'part-%02d.b64' $i); [ -s "$f" ] || { echo "missing $f - paste that part first"; exit 1; }; i=$((i+1)); done
  cat part-*.b64 > kit.b64
  echo "ea89edbc71862ad18e64329a810c8cf07d777e68a2898f21f66766adca0bbb9a  kit.b64" | $S -c - || { echo "parts do not add up to the right kit: an old part from another version may be in $D"; exit 1; }
  dec < kit.b64 > kit.tar.gz
  echo "0f8a64c425172ac75cbacb05bf1d443179638b7e71a8ba5fea6275e6ab7aef29  kit.tar.gz" | $S -c -
  [ ! -e edb_toolkit ] || { echo "$D/edb_toolkit already exists - move it away first (mv edb_toolkit edb_toolkit.old)"; exit 1; }
  tar xzf kit.tar.gz
  echo; echo "edb_toolkit $(cat edb_toolkit/VERSION) is in $D/edb_toolkit"
  echo "Next: cd $D/edb_toolkit && sudo tools/install.sh"
) || echo "FINISH FAILED - read the message above"
