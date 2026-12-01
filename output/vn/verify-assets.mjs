import assert from 'node:assert/strict';
import { readFile,writeFile } from 'node:fs/promises';
import { chromium } from 'playwright-core';

const plan=JSON.parse(await readFile('output/vn/species-distribution.json','utf8'));
const verification=JSON.parse(await readFile('output/vn/database-verification.json','utf8'));
const browser=await chromium.launch({executablePath:'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',headless:true});
try {
  const page=await browser.newPage();const cards=[];
  for(const fish of verification.species){
    const file=`public${fish.image}`;const bytes=await readFile(file);
    assert.equal(bytes.toString('ascii',8,12),'WEBP',file);
    const url=`data:image/webp;base64,${bytes.toString('base64')}`;
    const info=await page.evaluate(async url=>{
      const img=new Image();img.src=url;await img.decode();const canvas=document.createElement('canvas');canvas.width=img.width;canvas.height=img.height;
      const ctx=canvas.getContext('2d');ctx.drawImage(img,0,0);const data=ctx.getImageData(0,0,img.width,img.height).data;
      let transparent=0,solid=0;for(let i=3;i<data.length;i+=4){transparent+=data[i]===0;solid+=data[i]>=245;}
      return {width:img.width,height:img.height,transparent,solid};
    },url);
    if(plan.promoted.some(p=>p.id===fish.id)){
      assert.equal(info.width,1536);assert.equal(info.height,1024);
      assert.ok(info.transparent>info.width*info.height*0.1,file);assert.ok(info.solid>info.width*info.height*0.05,file);
      cards.push({...fish,url});
    }
  }
  await page.setViewportSize({width:1200,height:900});
  await page.setContent(`<style>body{margin:0;background:#e5e7eb;font:14px Arial}.grid{display:grid;grid-template-columns:repeat(2,1fr);gap:12px;padding:12px}.card{background:white;padding:10px}.card img{display:block;width:100%;height:260px;object-fit:contain}</style><div class="grid">${cards.map(f=>`<div class="card"><img src="${f.url}"><div>${f.name}</div></div>`).join('')}</div>`);
  await page.evaluate(()=>Promise.all([...document.images].map(img=>img.decode())));
  await page.screenshot({path:'output/vn/fish-contact-sheet.png',fullPage:true});
  console.log(`Verified ${verification.species.length} canonical paths; all ${cards.length} new portraits decode with transparent alpha.`);
}finally{await browser.close();}
