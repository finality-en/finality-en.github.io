#!/usr/bin/env python3
# Diamond: no placing in the warzone from Y 156 up, no breaking/placing below Y 10. Then the liquid clear box = Y 10-155.
import sys, os, shutil, time, yaml
f, lc = sys.argv[1], sys.argv[2]
shutil.copy2(f, f + ".bak-" + time.strftime("%Y%m%d-%H%M"))
d = yaml.safe_load(open(f)); R = d["regions"]
def region(mn, mx, flags):
    return {"min": {"x": mn[0], "y": mn[1], "z": mn[2]}, "max": {"x": mx[0], "y": mx[1], "z": mx[2]},
            "members": {}, "flags": flags, "owners": {}, "type": "cuboid", "priority": 5}
R["warzone_ceiling"] = region((-200, 156, -201), (200, 319, 199), {"block-place": "deny"})
R["warzone_floor"] = region((-200, -64, -201), (200, 9, 199), {"block-break": "deny", "block-place": "deny"})
st = os.stat(f)
yaml.safe_dump(d, open(f, "w"), default_flow_style=False, sort_keys=False, width=120)
os.chown(f, st.st_uid, st.st_gid)
print("✅ warzone_ceiling: Y 156-319 no placing | warzone_floor: Y -64-9 no breaking/placing (priority 5)")
if os.path.exists(lc):
    s = open(lc).read().split("\n")
    s = ["min: [-200, 10, -201]" if l.startswith("min:") else "max: [200, 155, 199]" if l.startswith("max:") else l for l in s]
    open(lc, "w").write("\n".join(s)); print("✅ liquid clear box: Y 10-155")
else:
    print("ℹ FinalityLiquidClear config not there yet - run the Diamond regen setup first, then this again")
print("➡ Diamond console NOW: rg load -w world")
