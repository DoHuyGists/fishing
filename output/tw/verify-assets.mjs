import assert from 'node:assert/strict';
import { readFile, readdir, stat, writeFile } from 'node:fs/promises';
import { chromium } from 'playwright-core';
const read = async f => JSON.parse(await readFile('output/tw/' + f, 'utf8'));
const areas = await read('areas.json');
const fish = await read('promoted.json');
const partial = process.argv.includes('--partial');
const rows = areas.flatMap(a => ['dawn','day','dusk','night'].map(phase => ({file: 'public' + a.scene_path + '/' + phase + '.webp', label: a.title + ' / ' + phase, area:a.title, phase,type:'area'})));
rows.push(...fish.map(s=>({file:'public'+s.image,label:s.name,type:'fish'})));
const browser = await chromium.launch({ executablePath: 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe', headless: true });
try {
  const page = await browser.newPage();
  const checked=[];
  for (const row of rows) {
    try { await stat(row.file); } catch { if(partial) continue; throw Error('Missing ' + row.file); }
    const bytes=await readFile(row.file);
    assert.equal(bytes.toString('ascii',8,12),'WEBP',row.file);
    row.url='data:image/webp;base64,'+bytes.toString('base64');
    const details=await page.evaluate(async url=>{
      const img=new Image(); img.src=url; await img.decode();
      const canvas=document.createElement('canvas'); canvas.width=img.naturalWidth; canvas.height=img.naturalHeight;
      const ctx=canvas.getContext('2d',{willReadFrequently:true}); ctx.drawImage(img,0,0);
      const data=ctx.getImageData(0,0,canvas.width,canvas.height).data;
      let transparent=0,opaque=0,luminance=0,minX=canvas.width,minY=canvas.height,maxX=-1,maxY=-1;
      for(let i=0;i<data.length;i+=4){
        transparent+=data[i+3]===0; opaque+=data[i+3]>=245; luminance+=0.2126*data[i]+0.7152*data[i+1]+0.0722*data[i+2];
        if(data[i+3]>32){const x=(i/4)%canvas.width,y=Math.floor(i/4/canvas.width);minX=Math.min(minX,x);maxX=Math.max(maxX,x);minY=Math.min(minY,y);maxY=Math.max(maxY,y);}
      }
      return {width:canvas.width,height:canvas.height,transparent,opaque,bounds:{minX,minY,maxX,maxY},luminance:luminance/(canvas.width*canvas.height)};
    },row.url);
    if(row.type==='area'){assert.equal(details.width,1664,row.file);assert.equal(details.height,936,row.file);assert.equal(details.transparent,0,row.file);}
    else {
      assert.ok(details.transparent>details.width*details.height*0.1,row.file);
      assert.ok(details.opaque>details.width*details.height*0.05,row.file);
      const b=details.bounds;
      assert.ok(b.minX>1&&b.minY>1&&b.maxX<details.width-2&&b.maxY<details.height-2,'Clipped fish: '+row.file);
    }
    Object.assign(row,details,{bytes:bytes.length});checked.push(row);
  }
  for(const area of areas){
    const phases=checked.filter(r=>r.area===area.title);
    const night=phases.find(r=>r.phase==='night'),day=phases.find(r=>r.phase==='day');
    if(partial&&(!night||!day))continue;
    assert.ok(night.luminance<day.luminance*0.8,area.title+' night too bright');
  }
  for(const type of ['area','fish']){
    await page.setViewportSize({width:1440,height:900});
    const selected=checked.filter(r=>r.type===type);
    await page.setContent(`<style>body{margin:0;background:#1b2530;font:14px Arial}.grid{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;padding:8px}.card{background:#c8d1d7;color:#15202c}.card img{display:block;width:100%;height:${type==='area'?197:150}px;object-fit:contain}.label{padding:6px}</style><div class="grid">${selected.map(r=>`<div class="card"><img src="${r.url}"><div class="label">${r.label}</div></div>`).join('')}</div>`);
    await page.evaluate(async()=>Promise.all([...document.images].map(i=>i.decode())));
    await page.screenshot({path:'output/tw/'+type+'-contact-sheet.png',fullPage:true});
  }
  for(const s of (await read('database-backup.json')).species) await accessImage(s.image);
  if(!partial){assert.equal(checked.length,58);assert.equal((await readdir('public/area/TW')).length,10);assert.equal((await readdir('public/fish/TW')).length,18);}
  const report = {assets:checked.map(({url,...r})=>r),total:checked.length,bytes:checked.reduce((n,r)=>n+r.bytes,0)};
  await writeFile('output/tw/asset-verification.json', JSON.stringify(report, null, 2));
  console.log(JSON.stringify({total: report.total, bytes: report.bytes}));
} finally {await browser.close();}
async function accessImage(image){assert.ok(image);await stat('public'+image);}
