import re
import os

# Read the original HTML
print("Reading original HTML...")
with open('index.html', 'r', encoding='utf-8', errors='ignore') as f:
    html = f.read()

print(f"Original HTML size: {len(html)} bytes")

# Image mapping from framerusercontent URLs to local filenames
url_map = {
    '8VfS5zuMmDchIpaCf767I8rX7Y': 'hero1.jpg',
    'KCk7nP2M4mP1QclNxHPIrT1FvcA': 'hero2.jpg',
    '6SXUv7jMAEkw8PabtmC6TXNIiM': 'hero3.jpg',
    'PruQlxKuftAZHgOh7hJT3jaUbs': 'hero4.jpg',
    'd4YjsL7yalSYZREJ1IdNPmw': 'hero5.jpg',
    'W1Q88PlQfYXaGug9EBkmai9By4': 'hero6.jpg',
    'uS0nUv30GToaflDaraI9qVUIwU': 'elle-fanning.png',
    'gmhdX4XPuJvQqId9jDmFHb7cFE': 'hero7.jpg',
    '4pTVxnxo0Bvii8xP7hCmmozqx7s': 'hero8.jpg',
    'Hp4KG1pwKb6cl66bNB9b2pYWQ3Y': 'hero9.jpg',
    'c8yQcxKjBlCZWoqWoRoBRvjcKo': 'hero10.jpg',
    'cx71XZYYWfIozOc1rn55Bw': 'hero11.jpg',
    'pzsEcmp12GBybVJMMHJIQiRfEAQ': 'hero12.jpg',
    'HnQI4uTAjbgziEmMMInd3R6o9c': 'hero13.jpg',
    'iR48olgey2UZQ9FFhsWFne27Ag': 'hero14.jpg',
    'JUWRJbfPWXb05lTNw0q4p1jewc': 'hero15.jpg',
    'ZilMOyVNFhcvNyS9pG0hfM0Dv0': 'feature-ai.jpg',
    'AyPzyMylJEo92lHDAr0UVgNN0': 'feature-design.jpg',
    'w6D0Go6oSPqwIy3aBNxBEnvA8': 'feature-cms.png',
    'WB79UA8D6HufwUmuGE9WE1kIvD0': 'feature-collaborate.jpg',
    'Vop2a6Qgb62EAIB7lEzyqGTu2h0': 'analytics.png',
    'FAI4P9UsKm9pcZ4Y24wWOedWPw': 'ab-testing.png',
    'SVq3wMjRzI8z4l7yg3MqXxi0cw': 'lighthouse.png',
    '4gKZnsOSKARj5SbgbbbF1CNqro': 'logo-perplexity.png',
    'Juzj27np5nQ72k0J7YpYDkRadP8': 'avatar1.jpeg',
    'jahA3XCoyymepzfVgARpulpS088': 'perplexity-site.jpg',
    'fHZdIY2t1thgqdgOd1Z1bI4zYo': 'bg-perplexity.jpg',
    'O7xswHZEokohIpEuVGSmjWTUMc': 'logo-zapier.png',
    'sK7rKqHZBkgF2OJLJvHsHQSE1U': 'avatar2.jpeg',
    '9mtk5uZDzhW49DGn1UVXzihv6rs': 'zapier-site.jpg',
    'wD6CCUIINtCNzgZW9HQtNnW0YrU': 'bg-zapier.jpg',
    'VVlSsBCZwRNiKHsE4BiCZqBThM': 'logo-biograph.png',
    'lRJZqAacf8QpT647xsXwoU5Kn4': 'avatar3.jpeg',
    'z1so40168X5PrZJtNcF5eJtcuY': 'biograph-site.jpg',
    'GtBh9i5DeLNj6hcHPwwALi4SmQ': 'bg-biograph.jpg',
    'RkwWTf2otULCGv3QEORgS5bH7Eg': 'logo-cradle.png',
    'ef3wgXef7UtZHsMSvRwgFetdc': 'avatar4.jpeg',
    'du8RmYLySzMLh8EnmrV2AISXU': 'cradle-site.jpg',
    'QgULASvPNPL1E26jYHejis2LxM': 'bg-cradle.jpg',
    'f0zD56BWH0z8GfKM9dd8nMsCkc': 'logo-miro.png',
    'LGLA6ocNPTiDQkXmTgCNzigXM': 'avatar5.jpeg',
    '9vl2Y5wtIRc5hdlxM0YygMMq4': 'miro-site.jpg',
    'qxEBdj3ZfKwjiQwXRhWNrGpy3g': 'bg-miro.jpg',
    'SzKYlP68BhaloDCrMKantxTmoCA': 'arrow-back.png',
    'KSFWbTMQdDEmgaGOcFwdYRJ5SA': 'arrow-next.png',
    'smD7SfJ25lUSqJE10ux0HrO6w': 'marketplace1.jpg',
    'fIhyvfajNyhy9ct7A90HybRqKiw': 'marketplace2.jpg',
    'Zvkyaxjt4qlhVh1Zpb5xBBqGUhk': 'marketplace3.jpg',
    'Il06Yz3MNBZId4gi8qlnGGYM65U': 'marketplace4.jpg',
    'Fa1aqiYmThee9JxzNElxnM39hmk': 'marketplace5.jpg',
    'f87kWTHqfEpa3nF1T9qaqdncNJI': 'marketplace6.jpg',
    'RP1GJnHPuTnCVpNAFqDTB6Qh4': 'marketplace7.jpg',
    'kh7tDQQIEFfsxj6L6jYaNV8SNHI': 'marketplace8.jpg',
    '6yIEOWp0rRSjVANY5qgplhrbtEc': 'marketplace9.jpg',
    '4pnbJKHXZ3yVPxoOqhPK1BOyU': 'marketplace10.jpg',
    '6niHCFltzKZfcdZjTKDLdDVbDk': 'marketplace11.jpg',
    'OU0MaOwgUHt4MZLUcBUgfr1cZw': 'marketplace12.jpg',
    'T7mTKAvtWpogo0z6fdrDM505NE': 'person1-1.jpg',
    'ZZ17XsIm6R6jgXPlNe5IAIR5TSg': 'person1-2.jpg',
    'tJ1YRvrvTBbwSpv1IwKcqA79TO4': 'person1-avatar.jpeg',
    'pA3MmJW1o46qprilUjPEZTU4': 'person2-1.jpg',
    'jPOngrZm9nstoSdED47WRPjpsk': 'person2-2.jpg',
    'o9Ko5MuYowidYhIxp45BdFYPu6Q': 'person2-avatar.jpeg',
    'uuBOHO0BBtqF5qe6fknanXvnwwQ': 'person3-1.jpg',
    'FPqT7PX6A2tHbmXfq31QpCKTX1g': 'person3-2.jpg',
    'R05fVLx768zuCbbsvGN6dR5XmvM': 'person3-avatar.jpeg',
}

print("Replacing framerusercontent URLs with local paths...")
replaced_count = 0

for url_part, local_name in url_map.items():
    # Pattern to match framerusercontent image URLs
    pattern = r'https://framerusercontent\.com/images/' + re.escape(url_part) + r'[^\s\"\'\>\)\\]*'
    matches = re.findall(pattern, html)
    if matches:
        html = re.sub(pattern, f'images/{local_name}', html)
        replaced_count += len(matches)

print(f"Replaced {replaced_count} image URLs")

# Save as index-local.html
print("Saving modified HTML...")
with open('index-local.html', 'w', encoding='utf-8') as f:
    f.write(html)

print(f"Created index-local.html ({len(html)} bytes)")
print("Done! Open index-local.html to view the local replica.")
