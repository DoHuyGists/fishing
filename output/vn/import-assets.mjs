import assert from 'node:assert/strict';
import { readFile, writeFile } from 'node:fs/promises';
import { chromium } from 'playwright-core';

const jobs = JSON.parse(await readFile('output/vn/images.json','utf8'));
const inspectOnly = process.argv.includes('--inspect');
const browser = await chromium.launch({executablePath:'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',headless:true});
try {
  const page = await browser.newPage();
  const report = [];
  for (const job of jobs) {
    const encoded = (await readFile(job.source)).toString('base64');
    const result = await page.evaluate(async encoded => {
      const image = new Image(); image.src=`data:image/png;base64,${encoded}`; await image.decode();
      const canvas=document.createElement('canvas'); canvas.width=image.width; canvas.height=image.height;
      const ctx=canvas.getContext('2d',{willReadFrequently:true}); ctx.drawImage(image,0,0);
      const pixels=ctx.getImageData(0,0,canvas.width,canvas.height).data;
      let transparent=0,solid=0; const corners=[];
      for(let i=3;i<pixels.length;i+=4){transparent+=pixels[i]===0;solid+=pixels[i]>=245;}
      for (const [x,y] of [[0,0],[canvas.width-1,0],[0,canvas.height-1],[canvas.width-1,canvas.height-1]]) corners.push([...ctx.getImageData(x,y,1,1).data]);
      const url=canvas.toDataURL('image/webp',0.9);
      return {encoded:url.split(',')[1],width:canvas.width,height:canvas.height,transparent,solid,corners};
    },encoded);
    const {encoded: webp,...details}=result;
    console.log(JSON.stringify({fish:job.scientific,...details}));
    if(inspectOnly) continue;
    assert.ok(result.transparent>result.width*result.height*0.1,`No transparent background: ${job.scientific}`);
    assert.ok(result.solid>result.width*result.height*0.05,`No visible subject: ${job.scientific}`);
    const output=Buffer.from(webp,'base64');
    assert.equal(output.toString('ascii',8,12),'WEBP');
    await writeFile(`public${job.destination}`,output,{flag:'wx'});
    // Decode the saved WebP independently to verify preserved alpha and size.
    const saved=await readFile(`public${job.destination}`);
    const decoded=await page.evaluate(async encoded=>{
      const img=new Image();img.src=`data:image/webp;base64,${encoded}`;await img.decode();
      const canvas=document.createElement('canvas');canvas.width=img.width;canvas.height=img.height;
      const ctx=canvas.getContext('2d');ctx.drawImage(img,0,0);const d=ctx.getImageData(0,0,img.width,img.height).data;
      let transparent=0;for(let i=3;i<d.length;i+=4)transparent+=d[i]===0;
      return {width:img.width,height:img.height,transparent};
    },saved.toString('base64'));
    assert.equal(decoded.width,result.width);assert.equal(decoded.height,result.height);assert.equal(decoded.transparent,result.transparent);
    report.push({file:`public${job.destination}`,bytes:output.length,...details});
  }
  if(!inspectOnly) await writeFile('output/vn/asset-validation.json',JSON.stringify(report,null,2)+'\n');
} finally {await browser.close();}
