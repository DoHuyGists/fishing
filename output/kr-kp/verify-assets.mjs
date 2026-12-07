import assert from 'node:assert/strict';
import { readFile, readdir, stat, writeFile } from 'node:fs/promises';
import { chromium } from 'playwright-core';

const read = async file => JSON.parse(await readFile('output/kr-kp/' + file, 'utf8'));
const backup = await read('database-backup.json');
const sharedIds = (await read('shared.json')).map(s => s.id);
const plan = { areas: await read('areas.json'), promoted: await read('promoted.json'), shared: backup.species.filter(s => sharedIds.includes(s.id)) };
const partial = process.argv.includes('--partial');
const rows = [];
for (const area of plan.areas) for (const phase of ['dawn','day','dusk','night']) {
  rows.push({ file: `public${area.scene_path}/${phase}.webp`, label: `${area.title} / ${phase}`, type: 'area', phase, area: area.title });
}
for (const fish of plan.promoted) rows.push({ file: `public${fish.image}`, label: fish.name, type: 'fish' });
const browser = await chromium.launch({ executablePath: 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe', headless: true });
try {
  const page = await browser.newPage();
  const checked = [];
  for (const row of rows) {
    try { await stat(row.file); } catch { if (partial) continue; throw new Error(`Missing ${row.file}`); }
    const bytes = await readFile(row.file);
    assert.equal(bytes.toString('ascii',8,12), 'WEBP', row.file);
    row.url = `data:image/webp;base64,${bytes.toString('base64')}`;
    const details = await page.evaluate(async url => {
      const img = new Image(); img.src = url; await img.decode();
      const canvas = document.createElement('canvas'); canvas.width = img.naturalWidth; canvas.height = img.naturalHeight;
      const ctx = canvas.getContext('2d',{willReadFrequently:true}); ctx.drawImage(img,0,0);
      const data = ctx.getImageData(0,0,canvas.width,canvas.height).data;
      let transparent=0,opaque=0,luminance=0;
      for (let i=0;i<data.length;i+=4) {
        if (data[i+3]===0) transparent++;
        if (data[i+3]>=245) opaque++;
        luminance+=0.2126*data[i]+0.7152*data[i+1]+0.0722*data[i+2];
      }
      return {width:canvas.width,height:canvas.height,transparent,opaque,luminance:luminance/(canvas.width*canvas.height)};
    },row.url);
    if (row.type==='area') {
      assert.equal(details.width,1664,row.file); assert.equal(details.height,936,row.file);
      assert.equal(details.transparent,0,row.file);
    } else {
      assert.ok(details.transparent>details.width*details.height*0.1,row.file);
      assert.ok(details.opaque>details.width*details.height*0.05,row.file);
    }
    Object.assign(row,details,{bytes:bytes.length}); checked.push(row);
  }
  for (const area of plan.areas) {
    const phases=checked.filter(r=>r.area===area.title);
    if (partial && (!phases.some(r=>r.phase==='night') || !phases.some(r=>r.phase==='day'))) continue;
    assert.ok(phases.find(r=>r.phase==='night').luminance < phases.find(r=>r.phase==='day').luminance*0.8,area.title);
  }
  for (const group of ['KR','KP','fish']) {
    const type = group === 'fish' ? 'fish' : 'area';
    await page.setViewportSize({width:1440,height:900});
    const selected=checked.filter(r=>r.type===type && (type === 'fish' || r.file.startsWith(`public/area/${group}/`)));
    await page.setContent(`<style>body{margin:0;background:#1b2530;font:14px Arial}.grid{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;padding:8px}.card{background:#c8d1d7;color:#15202c}.card img{display:block;width:100%;height:${type==='area'?197:150}px;object-fit:contain}.label{padding:6px}</style><div class="grid">${selected.map(r=>`<div class="card"><img src="${r.url}"><div class="label">${r.label}</div></div>`).join('')}</div>`);
    await page.evaluate(async()=>Promise.all([...document.images].map(i=>i.decode())));
    await page.screenshot({path:`output/kr-kp/${group}-contact-sheet.png`,fullPage:true});
  }
  for (const country of ['KR','KP']) assert.equal((await readdir('public/area/' + country)).length,10);
  if (!partial) {
    assert.equal(checked.filter(r=>r.type==='area').length,80);
    assert.equal(checked.filter(r=>r.type==='fish').length,23);
    assert.equal((await readdir('public/fish/KR')).length + (await readdir('public/fish/KP')).length,23);
    for (const fish of plan.shared) {
      const bytes=await readFile(`public${fish.image}`);
      assert.equal(bytes.toString('ascii',8,12),'WEBP',fish.image);
    }
  }
  const report=checked.map(({url,...row})=>row);
  await writeFile('output/kr-kp/asset-validation.json',JSON.stringify(report,null,2)+'\n','utf8');
  console.log(JSON.stringify({areas:checked.filter(r=>r.type==='area').length,fish:checked.filter(r=>r.type==='fish').length,bytes:checked.reduce((n,r)=>n+r.bytes,0)}));
} finally {await browser.close();}
