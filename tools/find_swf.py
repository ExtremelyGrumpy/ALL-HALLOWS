import re, sys, io

html = open(r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\page.html", encoding="utf-8", errors="replace").read()

# 1) direct .swf URLs
urls = set(re.findall(r'https?://[^"\'\s<>]+?\.swf[^"\'\s<>]*', html))
for u in urls:
    print("URL:", u)

# 2) any string containing 'swf' inside JS
hits = set(re.findall(r'.{0,100}swf.{0,100}', html, re.I))
for h in list(hits)[:40]:
    print("CTX:", h.replace("\n", " ")[:200])

# 3) all cdn urls
cdn = set(re.findall(r'https?://cdn\.flasharch\.com/[^"\'\s<>]+', html))
for c in sorted(cdn):
    print("CDN:", c)
