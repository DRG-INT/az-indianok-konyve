#!/bin/zsh
# Az összes rekonstrukció kirajzolása, jelenetenként külön folyamatban (kevés memória miatt).
cd "$(dirname "$0")" || exit 1
for n in boritokep kenu cimkep cahokia hosszuhaz deszkahaz iglu; do
  [ -f ../../03_KEPEK_RENDEREK/$n.jpg ] || blender -b -P render3d.py -- $n 2>&1 | grep -E "KESZ|Error"
done
