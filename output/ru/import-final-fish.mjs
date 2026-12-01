import assert from 'node:assert/strict';
import { readFile, writeFile } from 'node:fs/promises';
import { chromium } from 'playwright-core';

const [job] = JSON.parse(await readFile('output/ru/fish-images-9.json','utf8'));
const browser = await chromium.launch({executablePath:'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',headless:true});
try {
  const page = await browser.newPage();
  const encoded = (await readFile(job.source)).toString('base64');
  const result = await page.evaluate(async encoded => {
    const image = new Image(); image.src=`data:image/png;base64,${encoded}`; await image.decode();
    const canvas=document.createElement('canvas'); canvas.width=image.width; canvas.height=image.height;
    const ctx=canvas.getContext('2d',{willReadFrequently:true}); ctx.drawImage(image,0,0);
    const pixels=ctx.getImageData(0,0,canvas.width,canvas.height).data;
    let transparent=0,solid=0;
    // Generated alpha can peak at 252-254. Near-opaque pixels are a visible subject.
    for(let i=3;i<pixels.length;i+=4){transparent+=pixels[i]===0;solid+=pixels[i]>=245;}
    if(transparent<canvas.width*canvas.height*0.1 || solid<canvas.width*canvas.height*0.05) throw Error('Invalid cutout alpha');
    const url=canvas.toDataURL('image/webp',0.9);
    if(!url.startsWith('data:image/webp;base64,')) throw Error('WebP unavailable');
    return {encoded:url.split(',')[1],width:canvas.width,height:canvas.height,transparent,solid};
  },encoded);
  const output=Buffer.from(result.encoded,'base64');
  assert.equal(output.toString('ascii',8,12),'WEBP');
  await writeFile(`public/${job.destination}`,output,{flag:'wx'});
  console.log(JSON.stringify({destination:job.destination,width:result.width,height:result.height,transparent:result.transparent,solid:result.solid,bytes:output.length}));
} finally {await browser.close();}
