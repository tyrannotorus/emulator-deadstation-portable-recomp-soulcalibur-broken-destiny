#!/bin/sh
# The module, for the Brick and the H700 handhelds (one executable): tools/build.sh WORK   (WORK: sdk/tools/prepare-game.sh's
# output, never in git). TG5040_ROOT: the TrimUI toolchain. No Vulkan library is linked: the SDK opens the driver at the start.
WORK=$(realpath -m "${1:?usage: tools/build.sh WORK}")
cd "$(dirname "$0")/.." || exit 1
TC=${TG5040_ROOT:?set TG5040_ROOT to the TrimUI toolchain}
mkdir -p build-brick || exit 1
[ -f sdk/nakagawa-recomp/tools/codegen.py ] || { echo "build: sdk/nakagawa-recomp is empty (git -C sdk submodule update --init)"; exit 2; }
sh sdk/tools/prepare-nakagawa.sh || exit 3
sh sdk/tools/translate-game.sh --if-stale "$WORK" || exit 3	# a new translator: the C again
rm -f build-brick/Soulcalibur_Broken_Destiny_recomp_module	# a failed build leaves no executable
python3 -I tools/patch-gen.py "$WORK/gen" build-brick/gen || exit 3
# WORK/sample-profile.afdo: where the game's time goes in fights on the Brick (sdk/local/dev/sample-profile.py; derived from the
# game, so never in git). Without it the game's code is built without a profile: the fights' game thread is about 4% slower.
PROFILE=""
if [ -f "$WORK/sample-profile.afdo" ]; then
	PROFILE="$(realpath "$WORK/sample-profile.afdo")"
	echo "build: sample profile $PROFILE"
else
	echo "build: NO sample profile ($WORK/sample-profile.afdo): the game's code is built without one"
fi
cmake -S . -B build-brick -G Ninja -DGEN="$PWD/build-brick/gen" -DCMAKE_TOOLCHAIN_FILE="$PWD/sdk/tools/toolchain/tg5040.cmake" \
	-DTG5040_ROOT="$TC" -DNK_SAMPLE_PROFILE="$PROFILE" > build-brick/configure.log || { tail -20 build-brick/configure.log; exit 3; }
ninja -C build-brick > build-brick/build.log 2>&1 || { grep -E "error|undefined" build-brick/build.log | head -20; exit 3; }
ls -la build-brick/Soulcalibur_Broken_Destiny_recomp_module
