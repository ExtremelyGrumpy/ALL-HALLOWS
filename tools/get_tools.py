import urllib.request, zipfile, os, sys

TMP = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\_tools"
os.makedirs(TMP, exist_ok=True)

def dl(url, out):
    print("GET", url)
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    data = urllib.request.urlopen(req, timeout=120).read()
    open(out, "wb").write(data)
    print("  saved", len(data), "->", out)

# 1) Adoptium Temurin JRE 21 (Windows x64 zip)
JRE = os.path.join(TMP, "jre21.zip")
if not os.path.exists(os.path.join(TMP, "jre")):
    dl("https://api.adoptium.net/v3/binary/latest/21/ga/windows/x64/jre/hotspot/normal/eclipse?project=jdk", JRE)
    with zipfile.ZipFile(JRE) as z:
        z.extractall(os.path.join(TMP, "jre"))
    print("JRE extracted")

# 2) JPEXS FFDec portable zip from GitHub releases
FFDEC = os.path.join(TMP, "ffdec.zip")
if not os.path.exists(os.path.join(TMP, "ffdec")):
    dl("https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version22.0.2/ffdec_22.0.2.zip", FFDEC)
    with zipfile.ZipFile(FFDEC) as z:
        z.extractall(os.path.join(TMP, "ffdec"))
    print("FFDec extracted")

print("TOOLS READY")
