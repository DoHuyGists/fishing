import assert from 'node:assert/strict';
import { readFile, readdir, mkdir, access, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { chromium } from 'playwright-core';

const browser = await chromium.launch({ executablePath: 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe', headless: true });
try {
  const page = await browser.newPage();
  for (const file of (await readdir('output/tw/jobs')).filter(f => f.endsWith('.json')).sort()) {
    const job = JSON.parse(await readFile('output/tw/jobs/' + file, 'utf8'));
    const target = path.resolve('public' + job.destination);
    assert.ok(['public/area/TW', 'public/fish/TW'].some(root => target.startsWith(path.resolve(root) + path.sep)));
    try { await access(target); continue; } catch (error) { if (error.code !== 'ENOENT') throw error; }
    console.log('Converting ' + job.destination);
    const result = await page.evaluate(async ({ encoded, fish }) => {
      const image = new Image(); image.src = 'data:image/png;base64,' + encoded; await image.decode();
      const canvas = document.createElement('canvas');
      const scale = Math.min(1, 1672 / image.naturalWidth);
      canvas.width = fish ? Math.round(image.naturalWidth * scale) : 1664;
      canvas.height = fish ? Math.round(image.naturalHeight * scale) : 936;
      const ctx = canvas.getContext('2d', { willReadFrequently: true });
      ctx.drawImage(image, 0, 0, canvas.width, canvas.height);
      const pixels = ctx.getImageData(0, 0, canvas.width, canvas.height).data;
      let transparent = 0, opaque = 0;
      for (let i = 3; i < pixels.length; i += 4) { transparent += pixels[i] === 0; opaque += pixels[i] >= 245; }
      if (fish && (transparent < canvas.width * canvas.height * 0.1 || opaque < canvas.width * canvas.height * 0.05)) throw Error('Invalid generated alpha');
      const url = canvas.toDataURL('image/webp', 0.9);
      if (!url.startsWith('data:image/webp;base64,')) throw Error('WebP encoding unavailable');
      return { encoded: url.split(',')[1], width: canvas.width, height: canvas.height, transparent };
    }, { encoded: (await readFile(job.source)).toString('base64'), fish: job.destination.startsWith('/fish/') });
    const bytes = Buffer.from(result.encoded, 'base64');
    assert.equal(bytes.toString('ascii', 8, 12), 'WEBP');
    await mkdir(path.dirname(target), { recursive: true });
    await writeFile(target, bytes, { flag: 'wx' });
    console.log(job.destination + ': ' + result.width + 'x' + result.height + ', ' + bytes.length + ' bytes');
  }
} finally { await browser.close(); }
