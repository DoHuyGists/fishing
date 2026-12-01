import assert from 'node:assert/strict';
import { existsSync } from 'node:fs';
import { readdir, readFile, writeFile, unlink } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { chromium } from 'playwright-core';

const root = path.resolve(fileURLToPath(new URL('../public/area/', import.meta.url)));
const executablePath = process.env.AREA_BROWSER ?? [
  'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
  'C:/Program Files/Google/Chrome/Application/chrome.exe', '/usr/bin/chromium',
].find(existsSync);
assert.ok(executablePath, 'Set AREA_BROWSER to an installed Chromium browser.');
const files = (await readdir(root, { recursive: true })).filter(file => /\.png$/i.test(file));
const browser = await chromium.launch({ executablePath, headless: true });
let originalBytes = 0, optimizedBytes = 0;
try {
  const page = await browser.newPage();
  for (const file of files) {
    const source = path.resolve(root, file);
    assert.ok(source.startsWith(root + path.sep), 'Source must remain inside public/area');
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
      canvas.getContext('2d').drawImage(original, 0, 0);
      const result = canvas.toDataURL('image/webp', 0.88);
      if (!result.startsWith('data:image/webp;base64,')) throw new Error('WebP encoding unavailable');
      return result.split(',')[1];
    }, input.toString('base64'));
    const binary = Buffer.from(output, 'base64');
    assert.ok(binary.length < input.length, `WebP must be smaller: ${file}`);
    await writeFile(destination, binary, { flag: 'wx' });
    const saved = await readFile(destination);
    await page.evaluate(async ({ original, converted }) => {
      const images = await Promise.all(['image/png', 'image/webp'].map(async (type, index) => {
        const image = new Image();
        image.src = `data:${type};base64,${index ? converted : original}`;
        await image.decode();
        return image;
      }));
      if (images[0].naturalWidth !== images[1].naturalWidth || images[0].naturalHeight !== images[1].naturalHeight) {
        throw new Error('Image dimensions changed');
      }
    }, { original: input.toString('base64'), converted: saved.toString('base64') });
    await unlink(source);
    originalBytes += input.length;
    optimizedBytes += binary.length;
    console.log(`${file}: ${Math.round(input.length / 1024)} -> ${Math.round(binary.length / 1024)} KiB`);
  }
  console.log(JSON.stringify({ count: files.length, originalBytes, optimizedBytes, reduction: `${(100 * (1 - optimizedBytes / originalBytes)).toFixed(1)}%` }));
} finally {
  await browser.close();
}
