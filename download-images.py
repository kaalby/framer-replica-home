import urllib.request
import os
import ssl
from urllib.parse import urlparse
import threading
from queue import Queue

# Disable SSL verification for simplicity
ssl._create_default_https_context = ssl._create_unverified_context

# Create images directory
images_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'images')
os.makedirs(images_dir, exist_ok=True)

# Image URLs
images = [
    ("https://framerusercontent.com/images/8VfS5zuMmDchIpaCf767I8rX7Y.jpg", "hero1.jpg"),
    ("https://framerusercontent.com/images/KCk7nP2M4mP1QclNxHPIrT1FvcA.jpg", "hero2.jpg"),
    ("https://framerusercontent.com/images/6SXUv7jMAEkw8PabtmC6TXNIiM.jpg", "hero3.jpg"),
    ("https://framerusercontent.com/images/PruQlxKuftAZHgOh7hJT3jaUbs.jpg", "hero4.jpg"),
    ("https://framerusercontent.com/images/d4YjsL7yalSYZREJ1IdNPmw.jpg", "hero5.jpg"),
    ("https://framerusercontent.com/images/W1Q88PlQfYXaGug9EBkmai9By4.jpg", "hero6.jpg"),
    ("https://framerusercontent.com/images/uS0nUv30GToaflDaraI9qVUIwU.png", "elle-fanning.png"),
    ("https://framerusercontent.com/images/gmhdX4XPuJvQqId9jDmFHb7cFE.jpg", "hero7.jpg"),
    ("https://framerusercontent.com/images/4pTVxnxo0Bvii8xP7hCmmozqx7s.jpg", "hero8.jpg"),
    ("https://framerusercontent.com/images/Hp4KG1pwKb6cl66bNB9b2pYWQ3Y.jpg", "hero9.jpg"),
    ("https://framerusercontent.com/images/c8yQcxKjBlCZWoqWoRoBRvjcKo.jpg", "hero10.jpg"),
    ("https://framerusercontent.com/images/cx71XZYYWfIozOc1rn55Bw.jpg", "hero11.jpg"),
    ("https://framerusercontent.com/images/pzsEcmp12GBybVJMMHJIQiRfEAQ.jpg", "hero12.jpg"),
    ("https://framerusercontent.com/images/HnQI4uTAjbgziEmMMInd3R6o9c.jpg", "hero13.jpg"),
    ("https://framerusercontent.com/images/iR48olgey2UZQ9FFhsWFne27Ag.jpg", "hero14.jpg"),
    ("https://framerusercontent.com/images/JUWRJbfPWXb05lTNw0q4p1jewc.jpg", "hero15.jpg"),
    ("https://framerusercontent.com/images/ZilMOyVNFhcvNyS9pG0hfM0Dv0.jpg", "feature-ai.jpg"),
    ("https://framerusercontent.com/images/AyPzyMylJEo92lHDAr0UVgNN0.jpg", "feature-design.jpg"),
    ("https://framerusercontent.com/images/w6D0Go6oSPqwIy3aBNxBEnvA8.png", "feature-cms.png"),
    ("https://framerusercontent.com/images/WB79UA8D6HufwUmuGE9WE1kIvD0.jpg", "feature-collaborate.jpg"),
    ("https://framerusercontent.com/images/Vop2a6Qgb62EAIB7lEzyqGTu2h0.png", "analytics.png"),
    ("https://framerusercontent.com/images/FAI4P9UsKm9pcZ4Y24wWOedWPw.png", "ab-testing.png"),
    ("https://framerusercontent.com/images/SVq3wMjRzI8z4l7yg3MqXxi0cw.png", "lighthouse.png"),
    ("https://framerusercontent.com/images/4gKZnsOSKARj5SbgbbbF1CNqro.png", "logo-perplexity.png"),
    ("https://framerusercontent.com/images/Juzj27np5nQ72k0J7YpYDkRadP8.jpeg", "avatar1.jpeg"),
    ("https://framerusercontent.com/images/jahA3XCoyymepzfVgARpulpS088.jpg", "perplexity-site.jpg"),
    ("https://framerusercontent.com/images/fHZdIY2t1thgqdgOd1Z1bI4zYo.jpg", "bg-perplexity.jpg"),
    ("https://framerusercontent.com/images/O7xswHZEokohIpEuVGSmjWTUMc.png", "logo-zapier.png"),
    ("https://framerusercontent.com/images/sK7rKqHZBkgF2OJLJvHsHQSE1U.jpeg", "avatar2.jpeg"),
    ("https://framerusercontent.com/images/9mtk5uZDzhW49DGn1UVXzihv6rs.jpg", "zapier-site.jpg"),
    ("https://framerusercontent.com/images/wD6CCUIINtCNzgZW9HQtNnW0YrU.jpg", "bg-zapier.jpg"),
    ("https://framerusercontent.com/images/VVlSsBCZwRNiKHsE4BiCZqBThM.png", "logo-biograph.png"),
    ("https://framerusercontent.com/images/lRJZqAacf8QpT647xsXwoU5Kn4.jpeg", "avatar3.jpeg"),
    ("https://framerusercontent.com/images/z1so40168X5PrZJtNcF5eJtcuY.jpg", "biograph-site.jpg"),
    ("https://framerusercontent.com/images/GtBh9i5DeLNj6hcHPwwALi4SmQ.jpg", "bg-biograph.jpg"),
    ("https://framerusercontent.com/images/RkwWTf2otULCGv3QEORgS5bH7Eg.png", "logo-cradle.png"),
    ("https://framerusercontent.com/images/ef3wgXef7UtZHsMSvRwgFetdc.jpeg", "avatar4.jpeg"),
    ("https://framerusercontent.com/images/du8RmYLySzMLh8EnmrV2AISXU.jpg", "cradle-site.jpg"),
    ("https://framerusercontent.com/images/QgULASvPNPL1E26jYHejis2LxM.jpg", "bg-cradle.jpg"),
    ("https://framerusercontent.com/images/f0zD56BWH0z8GfKM9dd8nMsCkc.png", "logo-miro.png"),
    ("https://framerusercontent.com/images/LGLA6ocNPTiDQkXmTgCNzigXM.jpeg", "avatar5.jpeg"),
    ("https://framerusercontent.com/images/9vl2Y5wtIRc5hdlxM0YygMMq4.jpg", "miro-site.jpg"),
    ("https://framerusercontent.com/images/qxEBdj3ZfKwjiQwXRhWNrGpy3g.jpg", "bg-miro.jpg"),
    ("https://framerusercontent.com/images/SzKYlP68BhaloDCrMKantxTmoCA.png", "arrow-back.png"),
    ("https://framerusercontent.com/images/KSFWbTMQdDEmgaGOcFwdYRJ5SA.png", "arrow-next.png"),
    ("https://framerusercontent.com/images/T7mTKAvtWpogo0z6fdrDM505NE.jpg", "person1-1.jpg"),
    ("https://framerusercontent.com/images/ZZ17XsIm6R6jgXPlNe5IAIR5TSg.jpg", "person1-2.jpg"),
    ("https://framerusercontent.com/images/tJ1YRvrvTBbwSpv1IwKcqA79TO4.jpeg", "person1-avatar.jpeg"),
    ("https://framerusercontent.com/images/pA3MmJW1o46qprilUjPEZTU4.jpg", "person2-1.jpg"),
    ("https://framerusercontent.com/images/jPOngrZm9nstoSdED47WRPjpsk.jpg", "person2-2.jpg"),
    ("https://framerusercontent.com/images/o9Ko5MuYowidYhIxp45BdFYPu6Q.jpeg", "person2-avatar.jpeg"),
    ("https://framerusercontent.com/images/uuBOHO0BBtqF5qe6fknanXvnwwQ.jpg", "person3-1.jpg"),
    ("https://framerusercontent.com/images/FPqT7PX6A2tHbmXfq31QpCKTX1g.jpg", "person3-2.jpg"),
    ("https://framerusercontent.com/images/R05fVLx768zuCbbsvGN6dR5XmvM.jpeg", "person3-avatar.jpeg"),
    ("https://framerusercontent.com/images/smD7SfJ25lUSqJE10ux0HrO6w.jpg", "marketplace1.jpg"),
    ("https://framerusercontent.com/images/fIhyvfajNyhy9ct7A90HybRqKiw.jpg", "marketplace2.jpg"),
    ("https://framerusercontent.com/images/Zvkyaxjt4qlhVh1Zpb5xBBqGUhk.jpg", "marketplace3.jpg"),
    ("https://framerusercontent.com/images/Il06Yz3MNBZId4gi8qlnGGYM65U.jpg", "marketplace4.jpg"),
    ("https://framerusercontent.com/images/Fa1aqiYmThee9JxzNElxnM39hmk.jpg", "marketplace5.jpg"),
    ("https://framerusercontent.com/images/f87kWTHqfEpa3nF1T9qaqdncNJI.jpg", "marketplace6.jpg"),
    ("https://framerusercontent.com/images/RP1GJnHPuTnCVpNAFqDTB6Qh4.jpg", "marketplace7.jpg"),
    ("https://framerusercontent.com/images/kh7tDQQIEFfsxj6L6jYaNV8SNHI.jpg", "marketplace8.jpg"),
    ("https://framerusercontent.com/images/6yIEOWp0rRSjVANY5qgplhrbtEc.jpg", "marketplace9.jpg"),
    ("https://framerusercontent.com/images/4pnbJKHXZ3yVPxoOqhPK1BOyU.jpg", "marketplace10.jpg"),
    ("https://framerusercontent.com/images/6niHCFltzKZfcdZjTKDLdDVbDk.jpg", "marketplace11.jpg"),
    ("https://framerusercontent.com/images/OU0MaOwgUHt4MZLUcBUgfr1cZw.jpg", "marketplace12.jpg"),
]

downloaded = 0
failed = 0
total = len(images)

def download_image(url, filename):
    global downloaded, failed
    filepath = os.path.join(images_dir, filename)
    try:
        headers = {'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'}
        req = urllib.request.Request(url, headers=headers)
        with urllib.request.urlopen(req, timeout=30) as response:
            with open(filepath, 'wb') as f:
                f.write(response.read())
        downloaded += 1
        print(f"\rDownloaded: {downloaded}/{total} ({failed} failed)", end='', flush=True)
    except Exception as e:
        failed += 1
        print(f"\nFailed: {filename} - {e}")

print("Starting image downloads...")
for url, filename in images:
    download_image(url, filename)

print(f"\n\nDownload complete!")
print(f"Downloaded: {downloaded}/{total}")
print(f"Failed: {failed}")
print(f"Images saved to: {images_dir}")
