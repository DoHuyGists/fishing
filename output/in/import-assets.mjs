import assert from 'node:assert/strict';
import { readFile, mkdir, access, readdir, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { chromium } from 'playwright-core';

const browser = await chromium.launch({ executablePath: 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe', headless: true });
try {
  const page = await browser.newPage();
  for (const name of (await readdir('output/in/jobs')).filter(n => n.endsWith('.json')).sort()) {
    const job = JSON.parse(await readFile('output/in/jobs/' + name, 'utf8'));
    const target = path.resolve('public' + job.destination);
    assert.ok(['public/area/IN', 'public/fish/IN'].some(root => target.startsWith(path.resolve(root) + path.sep)));
    try { await access(target); continue; } catch (error) { if (error.code !== 'ENOENT') throw error; }
    const encoded = (await readFile(job.source)).toString('base64');
    const result = await page.evaluate(async ({ encoded, fish }) => {
      const img = new Image(); img.src = 'data:image/png;base64,' + encoded; await img.decode();
      const canvas = document.createElement('canvas');
      const scale = Math.min(1, 1672 / img.naturalWidth);
      canvas.width = fish ? Math.round(img.naturalWidth * scale) : 1664;
      canvas.height = fish ? Math.round(img.naturalHeight * scale) : 936;
      const ctx = canvas.getContext('2d', { willReadFrequently: true });
      ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
      const pixels = ctx.getImageData(0, 0, canvas.width, canvas.height).data;
      let transparent = 0, solid = 0;
      for (let i = 3; i < pixels.length; i += 4) { transparent += pixels[i] === 0; solid += pixels[i] >= 245; }
      if (fish && (transparent < canvas.width * canvas.height * 0.1 || solid < canvas.width * canvas.height * 0.05)) throw Error('Invalid cutout alpha');
      const url = canvas.toDataURL('image/webp', 0.9);
      if (!url.startsWith('data:image/webp;base64,')) throw Error('WebP encoder unavailable');
      return { encoded: url.split(',')[1], width: canvas.width, height: canvas.height, transparent, solid };
    }, { encoded, fish: job.destination.startsWith('/fish/') });
    const output = Buffer.from(result.encoded, 'base64');
    assert.equal(output.toString('ascii', 8, 12), 'WEBP');
    await mkdir(path.dirname(target), { recursive: true });
    await writeFile(target, output, { flag: 'wx' });
    console.log(JSON.stringify({ file: job.destination, width: result.width, height: result.height, transparent: result.transparent, bytes: output.length }));
  }
} finally { await browser.close(); }
