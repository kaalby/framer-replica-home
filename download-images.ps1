# Framer.com Image Downloader
$downloadDir = "C:\Users\HP\Downloads\framer-replica\images"

# Create directory if not exists
New-Item -ItemType Directory -Force -Path $downloadDir | Out-Null

# Image URLs
$images = @(
    "https://framerusercontent.com/images/8VfS5zuMmDchIpaCf767I8rX7Y.jpg"
    "https://framerusercontent.com/images/KCk7nP2M4mP1QclNxHPIrT1FvcA.jpg"
    "https://framerusercontent.com/images/6SXUv7jMAEkw8PabtmC6TXNIiM.jpg"
    "https://framerusercontent.com/images/PruQlxKuftAZHgOh7hJT3jaUbs.jpg"
    "https://framerusercontent.com/images/d4YjsL7yalSYZREJ1IdNPmw.jpg"
    "https://framerusercontent.com/images/W1Q88PlQfYXaGug9EBkmai9By4.jpg"
    "https://framerusercontent.com/images/uS0nUv30GToaflDaraI9qVUIwU.png"
    "https://framerusercontent.com/images/gmhdX4XPuJvQqId9jDmFHb7cFE.jpg"
    "https://framerusercontent.com/images/4pTVxnxo0Bvii8xP7hCmmozqx7s.jpg"
    "https://framerusercontent.com/images/Hp4KG1pwKb6cl66bNB9b2pYWQ3Y.jpg"
    "https://framerusercontent.com/images/c8yQcxKjBlCZWoqWoRoBRvjcKo.jpg"
    "https://framerusercontent.com/images/cx71XZYYWfIozOc1rn55Bw.jpg"
    "https://framerusercontent.com/images/pzsEcmp12GBybVJMMHJIQiRfEAQ.jpg"
    "https://framerusercontent.com/images/HnQI4uTAjbgziEmMMInd3R6o9c.jpg"
    "https://framerusercontent.com/images/iR48olgey2UZQ9FFhsWFne27Ag.jpg"
    "https://framerusercontent.com/images/JUWRJbfPWXb05lTNw0q4p1jewc.jpg"
    "https://framerusercontent.com/images/ZilMOyVNFhcvNyS9pG0hfM0Dv0.jpg"
    "https://framerusercontent.com/images/AyPzyMylJEo92lHDAr0UVgNN0.jpg"
    "https://framerusercontent.com/images/w6D0Go6oSPqwIy3aBNxBEnvA8.png"
    "https://framerusercontent.com/images/WB79UA8D6HufwUmuGE9WE1kIvD0.jpg"
    "https://framerusercontent.com/images/Vop2a6Qgb62EAIB7lEzyqGTu2h0.png"
    "https://framerusercontent.com/images/FAI4P9UsKm9pcZ4Y24wWOedWPw.png"
    "https://framerusercontent.com/images/SVq3wMjRzI8z4l7yg3MqXxi0cw.png"
    "https://framerusercontent.com/images/4gKZnsOSKARj5SbgbbbF1CNqro.png"
    "https://framerusercontent.com/images/Juzj27np5nQ72k0J7YpYDkRadP8.jpeg"
    "https://framerusercontent.com/images/jahA3XCoyymepzfVgARpulpS088.jpg"
    "https://framerusercontent.com/images/fHZdIY2t1thgqdgOd1Z1bI4zYo.jpg"
    "https://framerusercontent.com/images/O7xswHZEokohIpEuVGSmjWTUMc.png"
    "https://framerusercontent.com/images/sK7rKqHZBkgF2OJLJvHsHQSE1U.jpeg"
    "https://framerusercontent.com/images/9mtk5uZDzhW49DGn1UVXzihv6rs.jpg"
    "https://framerusercontent.com/images/wD6CCUIINtCNzgZW9HQtNnW0YrU.jpg"
    "https://framerusercontent.com/images/VVlSsBCZwRNiKHsE4BiCZqBThM.png"
    "https://framerusercontent.com/images/lRJZqAacf8QpT647xsXwoU5Kn4.jpeg"
    "https://framerusercontent.com/images/z1so40168X5PrZJtNcF5eJtcuY.jpg"
    "https://framerusercontent.com/images/GtBh9i5DeLNj6hcHPwwALi4SmQ.jpg"
    "https://framerusercontent.com/images/RkwWTf2otULCGv3QEORgS5bH7Eg.png"
    "https://framerusercontent.com/images/ef3wgXef7UtZHsMSvRwgFetdc.jpeg"
    "https://framerusercontent.com/images/du8RmYLySzMLh8EnmrV2AISXU.jpg"
    "https://framerusercontent.com/images/QgULASvPNPL1E26jYHejis2LxM.jpg"
    "https://framerusercontent.com/images/f0zD56BWH0z8GfKM9dd8nMsCkc.png"
    "https://framerusercontent.com/images/LGLA6ocNPTiDQkXmTgCNzigXM.jpeg"
    "https://framerusercontent.com/images/9vl2Y5wtIRc5hdlxM0YygMMq4.jpg"
    "https://framerusercontent.com/images/qxEBdj3ZfKwjiQwXRhWNrGpy3g.jpg"
    "https://framerusercontent.com/images/SzKYlP68BhaloDCrMKantxTmoCA.png"
    "https://framerusercontent.com/images/KSFWbTMQdDEmgaGOcFwdYRJ5SA.png"
    "https://framerusercontent.com/images/T7mTKAvtWpogo0z6fdrDM505NE.jpg"
    "https://framerusercontent.com/images/ZZ17XsIm6R6jgXPlNe5IAIR5TSg.jpg"
    "https://framerusercontent.com/images/tJ1YRvrvTBbwSpv1IwKcqA79TO4.jpeg"
    "https://framerusercontent.com/images/pA3MmJW1o46qprilUjPEZTU4.jpg"
    "https://framerusercontent.com/images/jPOngrZm9nstoSdED47WRPjpsk.jpg"
    "https://framerusercontent.com/images/o9Ko5MuYowidYhIxp45BdFYPu6Q.jpeg"
    "https://framerusercontent.com/images/uuBOHO0BBtqF5qe6fknanXvnwwQ.jpg"
    "https://framerusercontent.com/images/FPqT7PX6A2tHbmXfq31QpCKTX1g.jpg"
    "https://framerusercontent.com/images/R05fVLx768zuCbbsvGN6dR5XmvM.jpeg"
    "https://framerusercontent.com/images/VIWmFrfNUIK2P8WIYQ4Ua9c934.jpg"
    "https://framerusercontent.com/images/8kfA250CYJnxt9EFHnnpzPUc.jpg"
    "https://framerusercontent.com/images/ES6EHt2zTDCmHphfdclqFkaWZI.jpeg"
    "https://framerusercontent.com/images/qwk8uaKP63nEsU6XcMXRdJhZrc0.jpg"
    "https://framerusercontent.com/images/qyNXMdqXgOJkfQGTSgeZPOHq5M.jpg"
    "https://framerusercontent.com/images/uPt0A13dbWuEBsj53ADbyjiIkM.jpeg"
    "https://framerusercontent.com/images/HqYJy8xxfhc5H9JOfPjCBk48QA.jpg"
    "https://framerusercontent.com/images/3Ex3lyxJLz3nUTh05iC1aBYmY.jpg"
    "https://framerusercontent.com/images/t3pMLJlDR6FRGUVjuhCnCAyL1E.jpeg"
    "https://framerusercontent.com/images/pOj4Cd6pGHkQr6bhmfvYgVtZgiQ.jpg"
    "https://framerusercontent.com/images/t3OtmJylDgejFFKy54fBzvZqwmE.jpg"
    "https://framerusercontent.com/images/kYB3teAPCDTdt6JCJzY5hm8ANPs.jpeg"
    "https://framerusercontent.com/images/AU3c6ZhW4C7YzFd9n1WN7QLA1A.jpg"
    "https://framerusercontent.com/images/ZK8JByfRYsj49GHhpipUJawLA8.jpg"
    "https://framerusercontent.com/images/ntJNK42cmGrsutN23K64K4RMLQ.jpeg"
    "https://framerusercontent.com/images/smD7SfJ25lUSqJE10ux0HrO6w.jpg"
    "https://framerusercontent.com/images/fIhyvfajNyhy9ct7A90HybRqKiw.jpg"
    "https://framerusercontent.com/images/Zvkyaxjt4qlhVh1Zpb5xBBqGUhk.jpg"
    "https://framerusercontent.com/images/Il06Yz3MNBZId4gi8qlnGGYM65U.jpg"
    "https://framerusercontent.com/images/Fa1aqiYmThee9JxzNElxnM39hmk.jpg"
    "https://framerusercontent.com/images/f87kWTHqfEpa3nF1T9qaqdncNJI.jpg"
    "https://framerusercontent.com/images/RP1GJnHPuTnCVpNAFqDTB6Qh4.jpg"
    "https://framerusercontent.com/images/kh7tDQQIEFfsxj6L6jYaNV8SNHI.jpg"
    "https://framerusercontent.com/images/6yIEOWp0rRSjVANY5qgplhrbtEc.jpg"
    "https://framerusercontent.com/images/4pnbJKHXZ3yVPxoOqhPK1BOyU.jpg"
    "https://framerusercontent.com/images/6niHCFltzKZfcdZjTKDLdDVbDk.jpg"
    "https://framerusercontent.com/images/OU0MaOwgUHt4MZLUcBUgfr1cZw.jpg"
    "https://framerusercontent.com/images/hsSLqLf0wX4vQhcKqxzmjyXRBM.jpg"
    "https://framerusercontent.com/images/nbxMw07HCfJYOpPqaGHcRb0kI.jpg"
    "https://framerusercontent.com/images/3ekNY9rinmwpBBuwc4XOB4CGpc.jpg"
    "https://framerusercontent.com/images/GaufUzbCBYaxsCpFx984JY0oMo.jpg"
    "https://framerusercontent.com/images/I6vnFqq358uO827gsbVa1cNetz8.jpg"
    "https://framerusercontent.com/images/83fGTObBnDCEzbrzWs4N7sjKvg.jpg"
    "https://framerusercontent.com/images/r1fqo945rGNuREqJlTyopc1WRM.jpg"
    "https://framerusercontent.com/images/t39e4H1XyGmksFf9E7ivX0AmNEU.jpg"
    "https://framerusercontent.com/images/SCjMhHHMbZZBJuozvdYMTeg.jpg"
    "https://framerusercontent.com/images/OjF5SA5Ne2fQF3GOSWFEnpZ6tJ4.jpg"
)

$count = 0
$total = $images.Count

foreach ($url in $images) {
    $count++
    $filename = [System.IO.Path]::GetFileName($url.Split('?')[0])
    $filepath = Join-Path $downloadDir $filename
    
    Write-Host "[$count/$total] Downloading $filename..." -NoNewline
    
    try {
        Invoke-WebRequest -Uri $url -OutFile $filepath -TimeoutSec 30 -ErrorAction SilentlyContinue
        Write-Host " OK" -ForegroundColor Green
    } catch {
        Write-Host " FAILED" -ForegroundColor Red
    }
}

Write-Host "`nDownload complete! Downloaded $count images to $downloadDir"
