#!/usr/bin/env python3
"""Point the in-game /guide command at the new per-server guides (finality-classes config.yml).
SpearMace -> https://finalitymc.org/guide/spearmace/   Diamond -> https://finalitymc.org/guide/diamond/
Makes a .bak copy first. Then run 'class reload' in each server console."""
import re, shutil, time, os
V = "/var/lib/pterodactyl/volumes/"
SERVERS = {"SpearMace": ("9b618852-57d9-4326-b2ae-506798142a97", "spearmace", "the SpearMace SMP guide"),
           "Diamond": ("71ff3aec-d103-4466-a9cd-58c06500b906", "diamond", "the Diamond SMP guide")}
TOPICS = [("start", "Getting Started", "#start"), ("schedule", "KOTH & Schedule", "#schedule"), ("warzone", "Warzone", "#warzone"),
          ("bosses", "Bosses", "#bosses"), ("classes", "Classes", "https://finalitymc.org/classes/"),
          ("upgrades", "Class Upgrades", "https://finalitymc.org/classes/#upgrades"), ("koth", "KOTH Class Roll", "https://finalitymc.org/classes/#roll"),
          ("items", "Custom Gear", "#gear"), ("recipes", "Recipes", "https://finalitymc.org/guide/recipes/"),
          ("crates", "Crates & Keys", "#loot"), ("challenges", "Challenges", "#loot"), ("teams", "Teams", "#loot"),
          ("pvp", "PvP & Combat", "#rules"), ("rules", "Rules", "#rules"), ("anticheat", "Fair Play", "#rules"),
          ("commands", "Commands", "#commands"), ("faq", "FAQ", "#faq")]
for label, (vol, slug, home) in SERVERS.items():
    f = V + vol + "/plugins/finality-classes/config.yml"
    if not os.path.exists(f):
        print(f"{label}: {f} not found, skipped"); continue
    s = open(f, encoding="utf-8").read()
    m = re.search(r"(?m)^guide:\n(?:(?:[ \t].*|[ \t]*)\n)*", s)
    if not m:
        print(f"{label}: no guide: section found, skipped"); continue
    block = ("guide:\n"
             f"  url: \"https://finalitymc.org/guide/{slug}/\"\n"
             f"  home-name: \"{home}\"\n"
             "  message: \"{prefix}&7Open {topic}&7: &b&n{url}\"\n"
             "  hover: \"&7Click to open in your browser\"\n"
             "  topics-line: \"&8Topics: &f{topics} &8· /guide <topic>\"\n"
             "  unknown: \"{prefix}&7Unknown topic. Try: &f{topics}\"\n"
             "  topics:\n" + "".join(f"    {k}: {{name: \"&f{n}\", path: \"{p}\"}}\n" for k, n, p in TOPICS) + "\n")
    shutil.copy2(f, f + ".bak-" + time.strftime("%Y%m%d-%H%M%S"))
    st = os.stat(f)
    open(f, "w", encoding="utf-8").write(s[:m.start()] + block + s[m.end():])
    os.chown(f, st.st_uid, st.st_gid)
    print(f"{label}: /guide now opens https://finalitymc.org/guide/{slug}/ ({len(TOPICS)} topics)")
print("Done. Run  class reload  in the SpearMace and Diamond consoles.")
