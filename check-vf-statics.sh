#!/usr/bin/env bash
# Fails if HardenedRaids.dll has a static field whose type names a Vehicle Framework type ([Vehicles] / [SmashTools]).
# In dev mode, RimWorld's StaticConstructorOnStartupUtility.ReportProbablyMissingAttributes reads the type of every
# static field of every mod; without VF such a field throws TypeLoadException, the loading step stops before
# FloatMenuMakerMap.Init() and right-click orders no longer work (v1.121). Typical culprits: lambdas without captures
# and method groups (Where(t => ...), Any(Manual)) in VF code, cached by the compiler in static fields; write a loop.
set -euo pipefail
DLL="${1:-$(cd "$(dirname "$0")" && pwd)/Assemblies/HardenedRaids.dll}"
ILSPY="$(command -v ilspycmd || echo "$HOME/.dotnet/tools/ilspycmd")"
[ -x "$ILSPY" ] || { echo "check-vf-statics: ilspycmd missing (dotnet tool install -g ilspycmd)" >&2; exit 2; }
BAD="$("$ILSPY" -il "$DLL" | awk '/^[ \t]*\.class /{cls=$0} /\.field / && /[ \t]static[ \t]/ && /\[(Vehicles|SmashTools)\]/{gsub(/[ \t]+/," ",cls); gsub(/[ \t]+/," "); print cls " ->" $0}')"
if [ -n "$BAD" ]; then
    echo "check-vf-statics: static fields typed with Vehicle Framework types (dev mode without VF breaks right-click orders):" >&2
    echo "$BAD" >&2
    exit 1
fi
echo "check-vf-statics: ok"
