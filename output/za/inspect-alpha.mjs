import { readFile, readdir } from 'node:fs/promises';
import { chromium } from 'playwright-core';
const browser=await chromium.launch({executablePath:'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',headless:true});
try{
const page=await browser.newPage();
for(const name of (await readdir('output/za/jobs')).filter(n=>n.endsWith('.json'))){
const job=JSON.parse(await readFile('output/za/jobs/'+name,'utf8'));
if(!job.destination.startsWith('/fish/'))continue;
const encoded=(await readFile(job.source)).toString('base64');
const histogram=await page.evaluate(async encoded=>{
const img=new Image();img.src='data:image/png;base64,'+encoded;await img.decode();
const canvas=document.createElement('canvas');canvas.width=img.naturalWidth;canvas.height=img.naturalHeight;
const ctx=canvas.getContext('2d',{willReadFrequently:true});ctx.drawImage(img,0,0);
const data=ctx.getImageData(0,0,canvas.width,canvas.height).data;
const bins={};for(let i=3;i<data.length;i+=4)bins[data[i]]=(bins[data[i]]??0)+1;
return {width:canvas.width,height:canvas.height,transparent:bins[0]??0,opaque:Object.entries(bins).filter(([alpha])=>Number(alpha)>=245).reduce((n,[,count])=>n+count,0),minAlpha:Math.min(...Object.keys(bins).map(Number)),maxAlpha:Math.max(...Object.keys(bins).map(Number))};
},encoded);
console.log(JSON.stringify({file:job.destination,...histogram}));
}
}finally{await browser.close();}
