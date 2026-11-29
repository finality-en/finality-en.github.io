#!/bin/bash
# Everything from the night of 28/29 Nov in order. SMP + FFA must be STOPPED. Every step backs up what it changes
# and is safe to repeat. Final versions: FinalityItems 1.8.0, finality-classes 1.22.6, FinalityChallenges 1.4.0.
G=https://raw.githubusercontent.com/finality-en/finality-en.github.io
for id in 9b618852-57d9-4326-b2ae-506798142a97 $(basename $(ls -d /var/lib/pterodactyl/volumes/7bf900c2-* | head -1)); do
  if docker ps --format '{{.Names}}' | grep -q "$id"; then echo "❌ server $id is still running - stop the SMP and FFA first. Nothing changed."; exit 1; fi
done
step() { # name commit path sha [args...]
  local n=$1 c=$2 p=$3 s=$4; shift 4
  echo; echo "━━━━━━━━ $n ━━━━━━━━"
  curl -fsSL "$G/$c/downloads/$p" -o /tmp/m-step.sh && echo "$s  /tmp/m-step.sh" | sha256sum -c --quiet - || { echo "❌ $n: download/checksum failed - stopping here"; exit 1; }
  local d=$(dirname "$p"); local r=$G/$c/downloads; [ "$d" != "." ] && r=$r/$d
  R=$r bash /tmp/m-step.sh "$@" || { echo "❌ $n failed - stopping here (earlier steps are done and backed up)"; exit 1; }
}
step "1/5 Hex Wand true damage, combat tags, totem bundles" b09f78c tonight-fixes.sh d5d181b285360fc12a0dd1074e5dd779e9d8ede390b72108ca60f69199ab37e6
step "2/5 AxTrade money -> coins" b272649 axtrade-coins.sh 06d993966dfd1b64b270c08d2332a735fdda1fe3831e34b66eb00e589bcdc1f4
step "3/5 Berserker / Demon Wings / Pharo" 9f11f63 nerfs-1129.sh 42f6643dccf082d2210079bc0939edededb45248d40b4b20d372e18c0388729a
step "4/5 Coin drops + BLOCKS MINED hologram" ab50d59 coins-mined.sh e4de86e582bc2eb5af91e409cdf737db1c3f7221f877b2df96cce307898ed15c
step "5/5 dtAqxr7AW -> LordApplez transfer" 1c68e08 xfer/player-transfer.sh a66445e2780bad7d7330e5f85cd467c1b6b3e4d5ae7908a5467b00dca59bb50b \
  b66473a5-f927-4ad1-9831-149e8d7d0a6c dtAqxr7AW e308ab82-5cf8-458b-8ad7-feaf09dfe989 LordApplez move
echo; echo "━━━━━━━━ jars now in plugins ━━━━━━━━"
ls /var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins | grep -E "^(FinalityItems|finality-classes|FinalityChallenges)-"
echo; echo "✅ All done. Start the SMP + FFA, then run in console: fitems weapon refresh"
