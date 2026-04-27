import urllib.request
import ssl
ssl._create_default_https_context = ssl._create_unverified_context

# Download the page
print("Downloading framer.com...")
url = 'https://framer.com'
headers = {'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'}
req = urllib.request.Request(url, headers=headers)
with urllib.request.urlopen(req, timeout=60) as response:
    html = response.read().decode('utf-8', errors='ignore')

# Also try to get framer.com with www
print("Downloading www.framer.com...")
url2 = 'https://www.framer.com'
req2 = urllib.request.Request(url2, headers=headers)
try:
    with urllib.request.urlopen(req2, timeout=60) as response2:
        html2 = response2.read().decode('utf-8', errors='ignore')
        if len(html2) > len(html):
            html = html2
            print(f"Using www.framer.com version ({len(html)} bytes)")
except:
    print(f"Using framer.com version ({len(html)} bytes)")

with open('index.html', 'w', encoding='utf-8') as f:
    f.write(html)

print(f'Saved index.html ({len(html)} bytes)')
