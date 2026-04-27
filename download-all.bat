@echo off
setlocal EnableDelayedExpansion

echo Creating directories...
if not exist "images" mkdir images
cd images

echo Downloading images from framerusercontent.com...

set "baseUrl=https://framerusercontent.com/images/"

:: Hero section images
curl -sL -o hero1.jpg "https://framerusercontent.com/images/8VfS5zuMmDchIpaCf767I8rX7Y.jpg?width=960&height=2080"
curl -sL -o hero2.jpg "https://framerusercontent.com/images/KCk7nP2M4mP1QclNxHPIrT1FvcA.jpg?width=960&height=2080"
curl -sL -o hero3.jpg "https://framerusercontent.com/images/6SXUv7jMAEkw8PabtmC6TXNIiM.jpg?width=960&height=2080"
curl -sL -o hero4.jpg "https://framerusercontent.com/images/PruQlxKuftAZHgOh7hJT3jaUbs.jpg?width=1440&height=1320"
curl -sL -o hero5.jpg "https://framerusercontent.com/images/d4YjsL7yalSYZREJ1IdNPmw.jpg?width=1440&height=1680"
curl -sL -o hero6.jpg "https://framerusercontent.com/images/W1Q88PlQfYXaGug9EBkmai9By4.jpg?width=1440&height=1920"
curl -sL -o elle-fanning.png "https://framerusercontent.com/images/uS0nUv30GToaflDaraI9qVUIwU.png?width=2136&height=2160"
curl -sL -o hero7.jpg "https://framerusercontent.com/images/gmhdX4XPuJvQqId9jDmFHb7cFE.jpg?width=1440&height=1560"
curl -sL -o hero8.jpg "https://framerusercontent.com/images/4pTVxnxo0Bvii8xP7hCmmozqx7s.jpg?width=1440&height=1680"
curl -sL -o hero9.jpg "https://framerusercontent.com/images/Hp4KG1pwKb6cl66bNB9b2pYWQ3Y.jpg?width=960&height=1974"
curl -sL -o hero10.jpg "https://framerusercontent.com/images/c8yQcxKjBlCZWoqWoRoBRvjcKo.jpg?width=800&height=1728"
curl -sL -o hero11.jpg "https://framerusercontent.com/images/cx71XZYYWfIozOc1rn55Bw.jpg?width=960&height=2078"
curl -sL -o hero12.jpg "https://framerusercontent.com/images/pzsEcmp12GBybVJMMHJIQiRfEAQ.jpg?width=960&height=2080"
curl -sL -o hero13.jpg "https://framerusercontent.com/images/HnQI4uTAjbgziEmMMInd3R6o9c.jpg?width=1440&height=1200"
curl -sL -o hero14.jpg "https://framerusercontent.com/images/iR48olgey2UZQ9FFhsWFne27Ag.jpg?width=1440&height=1800"
curl -sL -o hero15.jpg "https://framerusercontent.com/images/JUWRJbfPWXb05lTNw0q4p1jewc.jpg?width=1440&height=1080"

:: Feature images
curl -sL -o feature-ai.jpg "https://framerusercontent.com/images/ZilMOyVNFhcvNyS9pG0hfM0Dv0.jpg?width=2480&height=1560"
curl -sL -o feature-design.jpg "https://framerusercontent.com/images/AyPzyMylJEo92lHDAr0UVgNN0.jpg?width=2480&height=1560"
curl -sL -o feature-cms.png "https://framerusercontent.com/images/w6D0Go6oSPqwIy3aBNxBEnvA8.png?width=2472&height=1570"
curl -sL -o feature-collaborate.jpg "https://framerusercontent.com/images/WB79UA8D6HufwUmuGE9WE1kIvD0.jpg?width=1440&height=906"
curl -sL -o analytics.png "https://framerusercontent.com/images/Vop2a6Qgb62EAIB7lEzyqGTu2h0.png?width=1915&height=1845"
curl -sL -o ab-testing.png "https://framerusercontent.com/images/FAI4P9UsKm9pcZ4Y24wWOedWPw.png?width=1100&height=1000"
curl -sL -o lighthouse.png "https://framerusercontent.com/images/SVq3wMjRzI8z4l7yg3MqXxi0cw.png?width=1400&height=900"

:: Testimonial logos and avatars
curl -sL -o logo-perplexity.png "https://framerusercontent.com/images/4gKZnsOSKARj5SbgbbbF1CNqro.png?width=240&height=240"
curl -sL -o avatar1.jpeg "https://framerusercontent.com/images/Juzj27np5nQ72k0J7YpYDkRadP8.jpeg?width=512&height=512"
curl -sL -o perplexity-site.jpg "https://framerusercontent.com/images/jahA3XCoyymepzfVgARpulpS088.jpg?width=800&height=500"
curl -sL -o bg-perplexity.jpg "https://framerusercontent.com/images/fHZdIY2t1thgqdgOd1Z1bI4zYo.jpg?width=870&height=870"
curl -sL -o logo-zapier.png "https://framerusercontent.com/images/O7xswHZEokohIpEuVGSmjWTUMc.png?width=240&height=240"
curl -sL -o avatar2.jpeg "https://framerusercontent.com/images/sK7rKqHZBkgF2OJLJvHsHQSE1U.jpeg?width=100&height=100"
curl -sL -o zapier-site.jpg "https://framerusercontent.com/images/9mtk5uZDzhW49DGn1UVXzihv6rs.jpg?width=800&height=500"
curl -sL -o bg-zapier.jpg "https://framerusercontent.com/images/wD6CCUIINtCNzgZW9HQtNnW0YrU.jpg?width=1160&height=1160"
curl -sL -o logo-biograph.png "https://framerusercontent.com/images/VVlSsBCZwRNiKHsE4BiCZqBThM.png?width=225&height=225"
curl -sL -o avatar3.jpeg "https://framerusercontent.com/images/lRJZqAacf8QpT647xsXwoU5Kn4.jpeg?width=512&height=512"
curl -sL -o biograph-site.jpg "https://framerusercontent.com/images/z1so40168X5PrZJtNcF5eJtcuY.jpg?width=920&height=570"
curl -sL -o bg-biograph.jpg "https://framerusercontent.com/images/GtBh9i5DeLNj6hcHPwwALi4SmQ.jpg?width=870&height=870"
curl -sL -o logo-cradle.png "https://framerusercontent.com/images/RkwWTf2otULCGv3QEORgS5bH7Eg.png?width=160&height=160"
curl -sL -o avatar4.jpeg "https://framerusercontent.com/images/ef3wgXef7UtZHsMSvRwgFetdc.jpeg?width=400&height=400"
curl -sL -o cradle-site.jpg "https://framerusercontent.com/images/du8RmYLySzMLh8EnmrV2AISXU.jpg?width=920&height=570"
curl -sL -o bg-cradle.jpg "https://framerusercontent.com/images/QgULASvPNPL1E26jYHejis2LxM.jpg?width=870&height=870"
curl -sL -o logo-miro.png "https://framerusercontent.com/images/f0zD56BWH0z8GfKM9dd8nMsCkc.png?width=240&height=240"
curl -sL -o avatar5.jpeg "https://framerusercontent.com/images/LGLA6ocNPTiDQkXmTgCNzigXM.jpeg?width=512&height=512"
curl -sL -o miro-site.jpg "https://framerusercontent.com/images/9vl2Y5wtIRc5hdlxM0YygMMq4.jpg?width=920&height=570"
curl -sL -o bg-miro.jpg "https://framerusercontent.com/images/qxEBdj3ZfKwjiQwXRhWNrGpy3g.jpg?width=870&height=870"

:: Navigation arrows
curl -sL -o arrow-back.png "https://framerusercontent.com/images/SzKYlP68BhaloDCrMKantxTmoCA.png?width=120&height=120"
curl -sL -o arrow-next.png "https://framerusercontent.com/images/KSFWbTMQdDEmgaGOcFwdYRJ5SA.png?width=120&height=120"

:: Testimonial personas
curl -sL -o person1-1.jpg "https://framerusercontent.com/images/T7mTKAvtWpogo0z6fdrDM505NE.jpg?width=800&height=600"
curl -sL -o person1-2.jpg "https://framerusercontent.com/images/ZZ17XsIm6R6jgXPlNe5IAIR5TSg.jpg?width=800&height=600"
curl -sL -o person1-avatar.jpeg "https://framerusercontent.com/images/tJ1YRvrvTBbwSpv1IwKcqA79TO4.jpeg?width=200&height=200"
curl -sL -o person2-1.jpg "https://framerusercontent.com/images/pA3MmJW1o46qprilUjPEZTU4.jpg?width=800&height=600"
curl -sL -o person2-2.jpg "https://framerusercontent.com/images/jPOngrZm9nstoSdED47WRPjpsk.jpg?width=800&height=600"
curl -sL -o person2-avatar.jpeg "https://framerusercontent.com/images/o9Ko5MuYowidYhIxp45BdFYPu6Q.jpeg?width=200&height=200"
curl -sL -o person3-1.jpg "https://framerusercontent.com/images/uuBOHO0BBtqF5qe6fknanXvnwwQ.jpg?width=800&height=600"
curl -sL -o person3-2.jpg "https://framerusercontent.com/images/FPqT7PX6A2tHbmXfq31QpCKTX1g.jpg?width=800&height=600"
curl -sL -o person3-avatar.jpeg "https://framerusercontent.com/images/R05fVLx768zuCbbsvGN6dR5XmvM.jpeg?width=200&height=200"

:: More marketplace images
curl -sL -o marketplace1.jpg "https://framerusercontent.com/images/smD7SfJ25lUSqJE10ux0HrO6w.jpg?width=720&height=540"
curl -sL -o marketplace2.jpg "https://framerusercontent.com/images/fIhyvfajNyhy9ct7A90HybRqKiw.jpg?width=720&height=540"
curl -sL -o marketplace3.jpg "https://framerusercontent.com/images/Zvkyaxjt4qlhVh1Zpb5xBBqGUhk.jpg?width=720&height=540"
curl -sL -o marketplace4.jpg "https://framerusercontent.com/images/Il06Yz3MNBZId4gi8qlnGGYM65U.jpg?width=720&height=540"
curl -sL -o marketplace5.jpg "https://framerusercontent.com/images/Fa1aqiYmThee9JxzNElxnM39hmk.jpg?width=720&height=540"
curl -sL -o marketplace6.jpg "https://framerusercontent.com/images/f87kWTHqfEpa3nF1T9qaqdncNJI.jpg?width=720&height=540"
curl -sL -o marketplace7.jpg "https://framerusercontent.com/images/RP1GJnHPuTnCVpNAFqDTB6Qh4.jpg?width=720&height=540"
curl -sL -o marketplace8.jpg "https://framerusercontent.com/images/kh7tDQQIEFfsxj6L6jYaNV8SNHI.jpg?width=720&height=540"
curl -sL -o marketplace9.jpg "https://framerusercontent.com/images/6yIEOWp0rRSjVANY5qgplhrbtEc.jpg?width=720&height=540"
curl -sL -o marketplace10.jpg "https://framerusercontent.com/images/4pnbJKHXZ3yVPxoOqhPK1BOyU.jpg?width=720&height=540"
curl -sL -o marketplace11.jpg "https://framerusercontent.com/images/6niHCFltzKZfcdZjTKDLdDVbDk.jpg?width=720&height=540"
curl -sL -o marketplace12.jpg "https://framerusercontent.com/images/OU0MaOwgUHt4MZLUcBUgfr1cZw.jpg?width=720&height=540"

echo.
echo All images downloaded successfully!
echo Location: %cd%
pause
