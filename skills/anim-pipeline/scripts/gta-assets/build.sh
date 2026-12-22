#!/usr/bin/env bash
# Builds GtaAssets.exe beside this file with the .NET Framework compiler that ships with Windows (no SDK).
# CodeWalker.Core.dll, SharpDX.dll and SharpDX.Mathematics.dll are copied from EZ_CW_DIR (required).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cw="${EZ_CW_DIR:?set EZ_CW_DIR to the folder with CodeWalker.Core.dll, SharpDX.dll and SharpDX.Mathematics.dll}"
for n in CodeWalker.Core.dll SharpDX.dll SharpDX.Mathematics.dll; do cp -f "$cw/$n" "$here/$n"; done
fw="C:/Windows/Microsoft.NET/Framework64/v4.0.30319"
cd "$here"
"$fw/csc.exe" -nologo -platform:x64 -out:GtaAssets.exe -reference:"$fw/netstandard.dll" \
  -reference:CodeWalker.Core.dll -reference:SharpDX.dll -reference:SharpDX.Mathematics.dll GtaAssets.cs
echo "built $here/GtaAssets.exe"
