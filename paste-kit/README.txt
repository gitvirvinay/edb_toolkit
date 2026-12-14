edb_toolkit v3.3.1-1-gfc007c1 (2026-12-14) - paste kit, 9 parts + finish.sh

On the server, as your own admin account (not enterprisedb), in a bash shell:

  1. Open part-01.sh on your laptop, select all, copy, paste into the terminal, press Enter.
     It ends with "part 1 of 9: OK". If it says DAMAGED, paste the same part again.
     (Or: save the text with an editor on the server and run: bash part-01.sh)
  2. Do the same for part-02.sh ... part-09.sh, in any order.
  3. Paste finish.sh last. It checks every part and the whole kit, then unpacks to ~/edb_kit/edb_toolkit.
  4. cd ~/edb_kit/edb_toolkit && sudo tools/install.sh

Notes
  - The kit holds only committed files from commit fc007c1; never your conf/site.env.
  - Pasting a part twice is harmless; it overwrites its own file.
  - To start clean after a failed attempt: rm -rf ~/edb_kit
  - Whole-kit checksum (sha256 of the archive): 61a186bcb09c32557a8524d8b52e7361522047bbe558d5a91f821d076e77e66c
