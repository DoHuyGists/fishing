import assert from 'node:assert/strict';
import { readFile, writeFile, mkdir } from 'node:fs/promises';
import path from 'node:path';
import { chromium } from 'playwright-core';

// Convert generated assets only; preserve originals and refuse replacements.
const root = path.resolve('public');
const jobs = JSON.parse(await readFile(process.argv[2], 'utf8'));
const browser = await chromium.launch({
  executablePath: 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
  headless: true,
});
try {
  const page = await browser.newPage();
  for (const job of jobs) {
    const target = path.resolve(root, job.destination);
    assert.ok(target.startsWith(root + path.sep));
    const encoded = (await readFile(job.source)).toString('base64');
    const result = await page.evaluate(async ({ encoded, fish }) => {
      const img = new Image();
      img.src = `data:image/png;base64,${encoded}`;
      await img.decode();
      const canvas = document.createElement('canvas');
      canvas.width = fish ? img.naturalWidth : 1664;
      canvas.height = fish ? img.naturalHeight : 936;
      const context = canvas.getContext('2d', { willReadFrequently: true });
      if (fish) context.drawImage(img, 0, 0);
      else {
        const ratio = canvas.width / canvas.height;
        const sw = Math.min(img.naturalWidth, img.naturalHeight * ratio);
        const sh = sw / ratio;
        context.drawImage(img, (img.naturalWidth - sw) / 2, (img.naturalHeight - sh) / 2,
          sw, sh, 0, 0, canvas.width, canvas.height);
      }
      const data = context.getImageData(0, 0, canvas.width, canvas.height).data;
      let transparent = 0, opaque = 0;
      for (let i = 3; i < data.length; i += 4) {
        if (data[i] === 0) transparent++;
        if (data[i] === 255) opaque++;
      }
      if (fish && (transparent < canvas.width * canvas.height * 0.1 || opaque === 0)) {
        throw new Error('Fish must have real transparent background and visible subject');
      }
      const url = canvas.toDataURL('image/webp', 0.9);
      if (!url.startsWith('data:image/webp;base64,')) throw new Error('WebP encoder unavailable');
      const check = new Image();
      check.src = url;
      await check.decode();
      if (check.naturalWidth !== canvas.width || check.naturalHeight !== canvas.height) throw new Error('Dimensions changed');
      return { encoded: url.split(',')[1], width: canvas.width, height: canvas.height, transparent };
    }, { encoded, fish: job.fish ?? false });
    await mkdir(path.dirname(target), { recursive: true });
    await writeFile(target, Buffer.from(result.encoded, 'base64'), { flag: 'wx' });
    console.log(JSON.stringify({ destination: job.destination, width: result.width,
      height: result.height, transparent: result.transparent }));
  }
} finally {
  await browser.close();
}
