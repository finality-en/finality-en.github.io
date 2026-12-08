#!/bin/bash
# FinalityRecipes 1.3.2 on every server that has it. Stops if the live jar has code the new one doesn't.
set -u
cd /tmp && curl -fsSLo FinalityRecipes-1.3.2.jar https://raw.githubusercontent.com/finality-en/finality-en.github.io/b716020/downloads/FinalityRecipes-1.3.2.jar && echo "b276d1dfdc9e4a7c8b84ba876ecb2534df941c5d537e9d95bbca25ab37bc8c20  FinalityRecipes-1.3.2.jar" | sha256sum -c || exit 1
unzip -Z1 FinalityRecipes-1.3.2.jar | grep '\.class$' | sort > /tmp/fr-new.txt
for S in 9b618852-57d9-4326-b2ae-506798142a97 71ff3aec-d103-4466-a9cd-58c06500b906 7bf900c2-aa97-4fcf-a0a3-78d93c283de9; do
  P=/var/lib/pterodactyl/volumes/$S/plugins; OLD=$(ls $P/FinalityRecipes*.jar 2>/dev/null | head -1); [ -n "$OLD" ] || continue
  MISSING=$(unzip -Z1 "$OLD" | grep '\.class$' | sort | comm -23 - /tmp/fr-new.txt)
  if [ -n "$MISSING" ]; then echo "$S: SKIPPED - live jar has classes the new one lacks:"; echo "$MISSING" | head; continue; fi
  mkdir -p $P/../plugins-disabled; mv "$OLD" $P/../plugins-disabled/ && cp FinalityRecipes-1.3.2.jar $P/ && chown $(stat -c %u:%g $P) $P/FinalityRecipes-1.3.2.jar && echo "$S: installed (old jar in plugins-disabled)"
done
echo "DONE - restart the servers listed as installed"
