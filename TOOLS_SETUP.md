# Toolchain

The decompilation was done with portable tools (nothing installed on the system):

- **Temurin JRE 21** — downloaded from `api.adoptium.net` (~49 MB zip)
- **JPEXS FFDec 22.0.2** — downloaded from GitHub releases (~15 MB zip)

`tools/get_tools.py` fetches and unpacks both into `_tools/`:

```
_tools/
  jre21.zip
  jre/jdk-21.0.13.1+2-jre/     <- java.exe lives here
  ffdec.zip
  ffdec/ffdec.jar
```

`_tools/` is gitignored because of the ~150 MB JRE modules file; re-run the script to rebuild it.

## Commands used

```powershell
$java = "_tools\jre\jdk-21.0.13.1+2-jre\bin\java.exe"

# decompile every ActionScript (frame code, sprite code, buttons, clip events)
& $java -jar _tools\ffdec\ffdec.jar -export script export_scripts allhallows.swf

# export all assets
& $java -jar _tools\ffdec\ffdec.jar -export shape  export_assets allhallows.swf
& $java -jar _tools\ffdec\ffdec.jar -export sound  export_assets allhallows.swf
& $java -jar _tools\ffdec\ffdec.jar -export sprite export_assets allhallows.swf
```

## Helper scripts

| Script | Purpose |
|---|---|
| `dl_swf.py` | download the SWF from FlashArch's CDN (MD5-verified) |
| `unzip_swf.py` | zlib-decompress `CWS` → `FWS`, walk the tag stream |
| `frame_map.py` | dump main-timeline frame labels + exports |
| `scan_hittest.py` | raw-bytecode grep across all 333 script blobs |
| `find_swf.py` | scrape the play page for the SWF URL |
| `get_tools.py` | fetch JRE + FFDec, extract |
