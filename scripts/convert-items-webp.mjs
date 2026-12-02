import assert from 'node:assert/strict';
import { existsSync } from 'node:fs';
import { readdir, readFile, writeFile, unlink } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { chromium } from 'playwright-core';

const root = fileURLToPath(new URL('../public/items/', import.meta.url));
const executablePath = process.env.ITEMS_BROWSER ?? [
  'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
  'C:/Program Files/Google/Chrome/Application/chrome.exe',
  '/usr/bin/chromium',
].find(existsSync);
assert.ok(executablePath, 'Set ITEMS_BROWSER to an installed Chromium browser.');
const files = (await readdir(root, { recursive: true })).filter(file => /\.png$/i.test(file));
const browser = await chromium.launch({ executablePath, headless: true });
let originalBytes = 0;
let optimizedBytes = 0;
try {
  const page = await browser.newPage();
  for (const file of files) {
    const source = path.resolve(root, file);
    assert.ok(source.startsWith(path.resolve(root) + path.sep));
    const destination = source.replace(/\.png$/i, '.webp');
    assert.ok(!existsSync(destination), `Destination already exists: ${destination}`);
    const input = await readFile(source);
    const output = await page.evaluate(async encoded => {
      const original = new Image();
      original.src = `data:image/png;base64,${encoded}`;
      await original.decode();
      const canvas = document.createElement('canvas');
      canvas.width = original.naturalWidth;
      canvas.height = original.naturalHeight;
      const context = canvas.getContext('2d');
      context.drawImage(original, 0, 0);
      const originalPixels = context.getImageData(0, 0, canvas.width, canvas.height).data;
      const result = canvas.toDataURL('image/webp', 0.9);
      if (!result.startsWith('data:image/webp;base64,')) throw new Error('WebP encoding unavailable');
      const converted = new Image();
      converted.src = result;
      await converted.decode();
      if (original.naturalWidth !== converted.naturalWidth || original.naturalHeight !== converted.naturalHeight) {
        throw new Error('Image dimensions changed');
      }
      context.clearRect(0, 0, canvas.width, canvas.height);
      context.drawImage(converted, 0, 0);
      const convertedPixels = context.getImageData(0, 0, canvas.width, canvas.height).data;
      for (let index = 3; index < originalPixels.length; index += 4) {
        if (originalPixels[index] !== convertedPixels[index]) throw new Error('Image transparency changed');
      }
      return result.split(',')[1];
    }, input.toString('base64'));
    const binary = Buffer.from(output, 'base64');
    assert.ok(binary.length < input.length, `WebP must be smaller: ${file}`);
    await writeFile(destination, binary, { flag: 'wx' });
    assert.deepEqual(await readFile(destination), binary);
    await unlink(source);
    originalBytes += input.length;
    optimizedBytes += binary.length;
    console.log(`${file}: ${Math.round(input.length / 1024)} -> ${Math.round(binary.length / 1024)} KiB`);
  }
  console.log(JSON.stringify({ count: files.length, originalBytes, optimizedBytes,
    reduction: originalBytes ? `${(100 * (1 - optimizedBytes / originalBytes)).toFixed(1)}%` : '0%' }));
} finally {
  await browser.close();
}
