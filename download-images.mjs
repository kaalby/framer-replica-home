import { promises as fs } from 'fs';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';
import https from 'https';
import http from 'http';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

const imagesDir = join(__dirname, 'images');

// Ensure images directory exists
await fs.mkdir(imagesDir, { recursive: true });

// All image URLs to download
const images = [
  // Hero images
  { url: 'https://framerusercontent.com/images/8VfS5zuMmDchIpaCf767I8rX7Y.jpg?width=960&height=2080', name: 'hero1.jpg' },
  { url: 'https://framerusercontent.com/images/KCk7nP2M4mP1QclNxHPIrT1FvcA.jpg?width=960&height=2080', name: 'hero2.jpg' },
  { url: 'https://framerusercontent.com/images/6SXUv7jMAEkw8PabtmC6TXNIiM.jpg?width=960&height=2080', name: 'hero3.jpg' },
  { url: 'https://framerusercontent.com/images/PruQlxKuftAZHgOh7hJT3jaUbs.jpg?width=1440&height=1320', name: 'hero4.jpg' },
  { url: 'https://framerusercontent.com/images/d4YjsL7yalSYZREJ1IdNPmw.jpg?width=1440&height=1680', name: 'hero5.jpg' },
  { url: 'https://framerusercontent.com/images/W1Q88PlQfYXaGug9EBkmai9By4.jpg?width=1440&height=1920', name: 'hero6.jpg' },
  { url: 'https://framerusercontent.com/images/uS0nUv30GToaflDaraI9qVUIwU.png?width=2136&height=2160', name: 'elle-fanning.png' },
  { url: 'https://framerusercontent.com/images/gmhdX4XPuJvQqId9jDmFHb7cFE.jpg?width=1440&height=1560', name: 'hero7.jpg' },
  { url: 'https://framerusercontent.com/images/4pTVxnxo0Bvii8xP7hCmmozqx7s.jpg?width=1440&height=1680', name: 'hero8.jpg' },
  { url: 'https://framerusercontent.com/images/Hp4KG1pwKb6cl66bNB9b2pYWQ3Y.jpg?width=960&height=1974', name: 'hero9.jpg' },
  { url: 'https://framerusercontent.com/images/c8yQcxKjBlCZWoqWoRoBRvjcKo.jpg?width=800&height=1728', name: 'hero10.jpg' },
  { url: 'https://framerusercontent.com/images/cx71XZYYWfIozOc1rn55Bw.jpg?width=960&height=2078', name: 'hero11.jpg' },
  { url: 'https://framerusercontent.com/images/pzsEcmp12GBybVJMMHJIQiRfEAQ.jpg?width=960&height=2080', name: 'hero12.jpg' },
  { url: 'https://framerusercontent.com/images/HnQI4uTAjbgziEmMMInd3R6o9c.jpg?width=1440&height=1200', name: 'hero13.jpg' },
  { url: 'https://framerusercontent.com/images/iR48olgey2UZQ9FFhsWFne27Ag.jpg?width=1440&height=1800', name: 'hero14.jpg' },
  { url: 'https://framerusercontent.com/images/JUWRJbfPWXb05lTNw0q4p1jewc.jpg?width=1440&height=1080', name: 'hero15.jpg' },
  // Feature images
  { url: 'https://framerusercontent.com/images/ZilMOyVNFhcvNyS9pG0hfM0Dv0.jpg?width=2480&height=1560', name: 'feature-ai.jpg' },
  { url: 'https://framerusercontent.com/images/AyPzyMylJEo92lHDAr0UVgNN0.jpg?width=2480&height=1560', name: 'feature-design.jpg' },
  { url: 'https://framerusercontent.com/images/w6D0Go6oSPqwIy3aBNxBEnvA8.png?width=2472&height=1570', name: 'feature-cms.png' },
  { url: 'https://framerusercontent.com/images/WB79UA8D6HufwUmuGE9WE1kIvD0.jpg?width=1440&height=906', name: 'feature-collaborate.jpg' },
  { url: 'https://framerusercontent.com/images/Vop2a6Qgb62EAIB7lEzyqGTu2h0.png?width=1915&height=1845', name: 'analytics.png' },
  { url: 'https://framerusercontent.com/images/FAI4P9UsKm9pcZ4Y24wWOedWPw.png?width=1100&height=1000', name: 'ab-testing.png' },
  { url: 'https://framerusercontent.com/images/SVq3wMjRzI8z4l7yg3MqXxi0cw.png?width=1400&height=900', name: 'lighthouse.png' },
  // Testimonial logos and avatars
  { url: 'https://framerusercontent.com/images/4gKZnsOSKARj5SbgbbbF1CNqro.png?width=240&height=240', name: 'logo-perplexity.png' },
  { url: 'https://framerusercontent.com/images/Juzj27np5nQ72k0J7YpYDkRadP8.jpeg?width=512&height=512', name: 'avatar1.jpeg' },
  { url: 'https://framerusercontent.com/images/jahA3XCoyymepzfVgARpulpS088.jpg?width=800&height=500', name: 'perplexity-site.jpg' },
  { url: 'https://framerusercontent.com/images/fHZdIY2t1thgqdgOd1Z1bI4zYo.jpg?width=870&height=870', name: 'bg-perplexity.jpg' },
  { url: 'https://framerusercontent.com/images/O7xswHZEokohIpEuVGSmjWTUMc.png?width=240&height=240', name: 'logo-zapier.png' },
  { url: 'https://framerusercontent.com/images/sK7rKqHZBkgF2OJLJvHsHQSE1U.jpeg?width=100&height=100', name: 'avatar2.jpeg' },
  { url: 'https://framerusercontent.com/images/9mtk5uZDzhW49DGn1UVXzihv6rs.jpg?width=800&height=500', name: 'zapier-site.jpg' },
  { url: 'https://framerusercontent.com/images/wD6CCUIINtCNzgZW9HQtNnW0YrU.jpg?width=1160&height=1160', name: 'bg-zapier.jpg' },
  { url: 'https://framerusercontent.com/images/VVlSsBCZwRNiKHsE4BiCZqBThM.png?width=225&height=225', name: 'logo-biograph.png' },
  { url: 'https://framerusercontent.com/images/lRJZqAacf8QpT647xsXwoU5Kn4.jpeg?width=512&height=512', name: 'avatar3.jpeg' },
  { url: 'https://framerusercontent.com/images/z1so40168X5PrZJtNcF5eJtcuY.jpg?width=920&height=570', name: 'biograph-site.jpg' },
  { url: 'https://framerusercontent.com/images/GtBh9i5DeLNj6hcHPwwALi4SmQ.jpg?width=870&height=870', name: 'bg-biograph.jpg' },
  { url: 'https://framerusercontent.com/images/RkwWTf2otULCGv3QEORgS5bH7Eg.png?width=160&height=160', name: 'logo-cradle.png' },
  { url: 'https://framerusercontent.com/images/ef3wgXef7UtZHsMSvRwgFetdc.jpeg?width=400&height=400', name: 'avatar4.jpeg' },
  { url: 'https://framerusercontent.com/images/du8RmYLySzMLh8EnmrV2AISXU.jpg?width=920&height=570', name: 'cradle-site.jpg' },
  { url: 'https://framerusercontent.com/images/QgULASvPNPL1E26jYHejis2LxM.jpg?width=870&height=870', name: 'bg-cradle.jpg' },
  { url: 'https://framerusercontent.com/images/f0zD56BWH0z8GfKM9dd8nMsCkc.png?width=240&height=240', name: 'logo-miro.png' },
  { url: 'https://framerusercontent.com/images/LGLA6ocNPTiDQkXmTgCNzigXM.jpeg?width=512&height=512', name: 'avatar5.jpeg' },
  { url: 'https://framerusercontent.com/images/9vl2Y5wtIRc5hdlxM0YygMMq4.jpg?width=920&height=570', name: 'miro-site.jpg' },
  { url: 'https://framerusercontent.com/images/qxEBdj3ZfKwjiQwXRhWNrGpy3g.jpg?width=870&height=870', name: 'bg-miro.jpg' },
  // Navigation arrows
  { url: 'https://framerusercontent.com/images/SzKYlP68BhaloDCrMKantxTmoCA.png?width=120&height=120', name: 'arrow-back.png' },
  { url: 'https://framerusercontent.com/images/KSFWbTMQdDEmgaGOcFwdYRJ5SA.png?width=120&height=120', name: 'arrow-next.png' },
  // Testimonial personas
  { url: 'https://framerusercontent.com/images/T7mTKAvtWpogo0z6fdrDM505NE.jpg?width=800&height=600', name: 'person1-1.jpg' },
  { url: 'https://framerusercontent.com/images/ZZ17XsIm6R6jgXPlNe5IAIR5TSg.jpg?width=800&height=600', name: 'person1-2.jpg' },
  { url: 'https://framerusercontent.com/images/tJ1YRvrvTBbwSpv1IwKcqA79TO4.jpeg?width=200&height=200', name: 'person1-avatar.jpeg' },
  { url: 'https://framerusercontent.com/images/pA3MmJW1o46qprilUjPEZTU4.jpg?width=800&height=600', name: 'person2-1.jpg' },
  { url: 'https://framerusercontent.com/images/jPOngrZm9nstoSdED47WRPjpsk.jpg?width=800&height=600', name: 'person2-2.jpg' },
  { url: 'https://framerusercontent.com/images/o9Ko5MuYowidYhIxp45BdFYPu6Q.jpeg?width=200&height=200', name: 'person2-avatar.jpeg' },
  { url: 'https://framerusercontent.com/images/uuBOHO0BBtqF5qe6fknanXvnwwQ.jpg?width=800&height=600', name: 'person3-1.jpg' },
  { url: 'https://framerusercontent.com/images/FPqT7PX6A2tHbmXfq31QpCKTX1g.jpg?width=800&height=600', name: 'person3-2.jpg' },
  { url: 'https://framerusercontent.com/images/R05fVLx768zuCbbsvGN6dR5XmvM.jpeg?width=200&height=200', name: 'person3-avatar.jpeg' },
  // More marketplace images
  { url: 'https://framerusercontent.com/images/smD7SfJ25lUSqJE10ux0HrO6w.jpg?width=720&height=540', name: 'marketplace1.jpg' },
  { url: 'https://framerusercontent.com/images/fIhyvfajNyhy9ct7A90HybRqKiw.jpg?width=720&height=540', name: 'marketplace2.jpg' },
  { url: 'https://framerusercontent.com/images/Zvkyaxjt4qlhVh1Zpb5xBBqGUhk.jpg?width=720&height=540', name: 'marketplace3.jpg' },
  { url: 'https://framerusercontent.com/images/Il06Yz3MNBZId4gi8qlnGGYM65U.jpg?width=720&height=540', name: 'marketplace4.jpg' },
  { url: 'https://framerusercontent.com/images/Fa1aqiYmThee9JxzNElxnM39hmk.jpg?width=720&height=540', name: 'marketplace5.jpg' },
  { url: 'https://framerusercontent.com/images/f87kWTHqfEpa3nF1T9qaqdncNJI.jpg?width=720&height=540', name: 'marketplace6.jpg' },
  { url: 'https://framerusercontent.com/images/RP1GJnHPuTnCVpNAFqDTB6Qh4.jpg?width=720&height=540', name: 'marketplace7.jpg' },
  { url: 'https://framerusercontent.com/images/kh7tDQQIEFfsxj6L6jYaNV8SNHI.jpg?width=720&height=540', name: 'marketplace8.jpg' },
  { url: 'https://framerusercontent.com/images/6yIEOWp0rRSjVANY5qgplhrbtEc.jpg?width=720&height=540', name: 'marketplace9.jpg' },
  { url: 'https://framerusercontent.com/images/4pnbJKHXZ3yVPxoOqhPK1BOyU.jpg?width=720&height=540', name: 'marketplace10.jpg' },
  { url: 'https://framerusercontent.com/images/6niHCFltzKZfcdZjTKDLdDVbDk.jpg?width=720&height=540', name: 'marketplace11.jpg' },
  { url: 'https://framerusercontent.com/images/OU0MaOwgUHt4MZLUcBUgfr1cZw.jpg?width=720&height=540', name: 'marketplace12.jpg' },
  // Additional images
  { url: 'https://framerusercontent.com/images/VIWmFrfNUIK2P8WIYQ4Ua9c934.jpg?width=800&height=600', name: 'person4-1.jpg' },
  { url: 'https://framerusercontent.com/images/8kfA250CYJnxt9EFHnnpzPUc.jpg?width=800&height=600', name: 'person4-2.jpg' },
  { url: 'https://framerusercontent.com/images/ES6EHt2zTDCmHphfdclqFkaWZI.jpeg?width=200&height=200', name: 'person4-avatar.jpeg' },
  { url: 'https://framerusercontent.com/images/qwk8uaKP63nEsU6XcMXRdJhZrc0.jpg?width=800&height=600', name: 'person5-1.jpg' },
  { url: 'https://framerusercontent.com/images/qyNXMdqXgOJkfQGTSgeZPOHq5M.jpg?width=800&height=600', name: 'person5-2.jpg' },
  { url: 'https://framerusercontent.com/images/uPt0A13dbWuEBsj53ADbyjiIkM.jpeg?width=200&height=200', name: 'person5-avatar.jpeg' },
  { url: 'https://framerusercontent.com/images/HqYJy8xxfhc5H9JOfPjCBk48QA.jpg?width=800&height=600', name: 'person6-1.jpg' },
  { url: 'https://framerusercontent.com/images/3Ex3lyxJLz3nUTh05iC1aBYmY.jpg?width=800&height=600', name: 'person6-2.jpg' },
  { url: 'https://framerusercontent.com/images/t3pMLJlDR6FRGUVjuhCnCAyL1E.jpeg?width=200&height=200', name: 'person6-avatar.jpeg' },
  { url: 'https://framerusercontent.com/images/pOj4Cd6pGHkQr6bhmfvYgVtZgiQ.jpg?width=800&height=600', name: 'person7-1.jpg' },
  { url: 'https://framerusercontent.com/images/t3OtmJylDgejFFKy54fBzvZqwmE.jpg?width=800&height=600', name: 'person7-2.jpg' },
  { url: 'https://framerusercontent.com/images/kYB3teAPCDTdt6JCJzY5hm8ANPs.jpeg?width=80&height=80', name: 'person7-avatar.jpeg' },
  { url: 'https://framerusercontent.com/images/AU3c6ZhW4C7YzFd9n1WN7QLA1A.jpg?width=800&height=600', name: 'person8-1.jpg' },
  { url: 'https://framerusercontent.com/images/ZK8JByfRYsj49GHhpipUJawLA8.jpg?width=800&height=600', name: 'person8-2.jpg' },
  { url: 'https://framerusercontent.com/images/ntJNK42cmGrsutN23K64K4RMLQ.jpeg?width=200&height=200', name: 'person8-avatar.jpeg' },
];

function downloadImage(url, filepath) {
  return new Promise((resolve, reject) => {
    const protocol = url.startsWith('https') ? https : http;
    
    const request = protocol.get(url, (response) => {
      if (response.statusCode === 302 || response.statusCode === 301) {
        // Follow redirects
        downloadImage(response.headers.location, filepath).then(resolve).catch(reject);
        return;
      }
      
      if (response.statusCode !== 200) {
        reject(new Error(`Failed to download ${url}: ${response.statusCode}`));
        return;
      }
      
      const chunks = [];
      response.on('data', chunk => chunks.push(chunk));
      response.on('end', () => {
        const buffer = Buffer.concat(chunks);
        fs.writeFile(filepath, buffer)
          .then(() => resolve())
          .catch(reject);
      });
    });
    
    request.on('error', reject);
    request.setTimeout(30000, () => {
      request.destroy();
      reject(new Error('Timeout'));
    });
  });
}

// Download images with concurrency control
const CONCURRENCY = 10;
let downloaded = 0;
let failed = 0;

async function downloadBatch(batch) {
  await Promise.all(batch.map(async (img) => {
    const filepath = join(imagesDir, img.name);
    try {
      await downloadImage(img.url, filepath);
      downloaded++;
      process.stdout.write(`\rDownloaded: ${downloaded}/${images.length} (${failed} failed)`);
    } catch (err) {
      failed++;
      console.error(`\nFailed: ${img.name} - ${err.message}`);
    }
  }));
}

console.log('Starting image downloads...');
const startTime = Date.now();

// Process in batches
for (let i = 0; i < images.length; i += CONCURRENCY) {
  const batch = images.slice(i, i + CONCURRENCY);
  await downloadBatch(batch);
}

const duration = ((Date.now() - startTime) / 1000).toFixed(1);
console.log(`\n\nDownload complete!`);
console.log(`Downloaded: ${downloaded}/${images.length}`);
console.log(`Failed: ${failed}`);
console.log(`Time: ${duration}s`);
