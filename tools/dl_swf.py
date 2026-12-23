import urllib.request, hashlib

URL = "https://cdn.flasharch.com/uploads/archived/2021/06/30/1778ada21638ea2dd32033d48e58dac1_20210630194607.swf"
OUT = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\allhallows.swf"

req = urllib.request.Request(URL, headers={"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)", "Referer": "https://flasharch.com/"})
data = urllib.request.urlopen(req, timeout=60).read()
open(OUT, "wb").write(data)
print("bytes:", len(data))
print("md5:", hashlib.md5(data).hexdigest())
print("magic:", data[:3], "compressed:", data[:1] in (b'C', b'Z'))
