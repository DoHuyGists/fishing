import assert from 'node:assert/strict';
import { readFile, readdir, stat } from 'node:fs/promises';
import path from 'node:path';
import { chromium } from 'playwright-core';

const plan = JSON.parse(await readFile('output/cn/species-distribution.json', 'utf8'));
const browser = await chromium.launch({ executablePath: 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe', headless: true });
const rows = [];
try {
  const page = await browser.newPage();
  for (const area of plan.areas) {
    for (const phase of ['dawn', 'day', 'dusk', 'night']) {
      const file = `public${area.scene_path}/${phase}.webp`;
      try { await stat(file); } catch { if (process.argv.includes('--partial')) continue; throw new Error(`Missing ${file}`); }
      rows.push({ file, label: `${area.title} / ${phase}`, type: 'area' });
    }
  }
  for (const fish of plan.promoted) rows.push({ file: `public/fish/CN/${fish.name.replaceAll(' ', '-')}.webp`, label: fish.name, type: 'fish' });
  for (const row of rows) {
    const input = await readFile(row.file);
    assert.equal(input.toString('ascii', 8, 12), 'WEBP');
    row.url = `data:image/webp;base64,${input.toString('base64')}`;
    const result = await page.evaluate(async url => {
      const img = new Image(); img.src = url; await img.decode();
      const canvas = document.createElement('canvas'); canvas.width = img.naturalWidth; canvas.height = img.naturalHeight;
      const ctx = canvas.getContext('2d', { willReadFrequently: true }); ctx.drawImage(img, 0, 0);
      const data = ctx.getImageData(0, 0, canvas.width, canvas.height).data;
      let transparent = 0, luminance = 0;
      for (let i = 0; i < data.length; i += 4) {
        if (data[i + 3] === 0) transparent++;
        luminance += 0.2126 * data[i] + 0.7152 * data[i + 1] + 0.0722 * data[i + 2];
      }
      return { width: canvas.width, height: canvas.height, transparent, luminance: luminance / (canvas.width * canvas.height) };
    }, row.url);
    if (row.type === 'area') assert.equal(result.width * 9, result.height * 16, row.file);
    else assert.ok(result.transparent > result.width * result.height * 0.1, row.file);
    console.log(JSON.stringify({ file: row.file, ...result, bytes: input.length }));
  }
  for (const type of ['area', 'fish']) {
    await page.setViewportSize({ width: type === 'area' ? 1440 : 1280, height: 900 });
    await page.setContent(`<style>body{margin:0;background:#202935;color:#fff;font:14px Arial}.grid{display:grid;grid-template-columns:repeat(${type === 'area' ? 4 : 3},1fr);gap:8px;padding:8px}.card{background:#d3d8dc;color:#182029;overflow:hidden}.card img{display:block;width:100%;height:${type === 'area' ? 197 : 150}px;object-fit:contain}.label{padding:6px}</style><div class="grid">${rows.filter(r => r.type === type).map(r => `<div class="card"><img src="${r.url}"><div class="label">${r.label}</div></div>`).join('')}</div>`);
    await page.evaluate(async () => Promise.all([...document.images].map(img => img.decode())));
    await page.screenshot({ path: `output/cn/${type}-contact-sheet.png`, fullPage: true });
  }
  const folders = await readdir('public/area/CN');
  assert.equal(folders.length, 10);
  console.log(JSON.stringify({ areas: rows.filter(r => r.type === 'area').length, fish: rows.filter(r => r.type === 'fish').length }));
} finally { await browser.close(); }
