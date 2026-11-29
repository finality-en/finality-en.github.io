#!/bin/bash
# Installs mc-console (bulk console commands for Finality Tools' "Bulk commands" button).
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
curl -fsSL "$R/mc-console" -o /tmp/mc-console && echo "5a4bee0ef59a727eb6db5b4374db9b1e6622f657755faa88a83229b83dad6f3e  /tmp/mc-console" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
install -m 755 /tmp/mc-console /usr/local/bin/mc-console && echo "✅ mc-console installed"
echo "list" | mc-console smp 0 && echo "(the SMP console now shows the player list - that was the test)"
