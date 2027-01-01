// Adds the dedicated Wither 3D viewer to the existing gallery without affecting turtle cards.
(()=>{
 const css=document.createElement('style');css.textContent='.wither-3d-card{position:relative;overflow:hidden}.wither-3d-frame{position:absolute;inset:0;width:100%;height:100%;border:0;opacity:0;pointer-events:none}.wither-3d-card.ready .wither-3d-frame{opacity:1;pointer-events:auto}.wither-3d-card.ready img{visibility:hidden}.wither-3d-error{position:absolute;bottom:2px;left:4px;font-size:10px;color:#f7d6a0;background:#18252acc;padding:2px 4px;border-radius:3px}';document.head.appendChild(css);
 const cards=document.getElementById('cards');if(!cards)return;
 function update(){for(const card of cards.querySelectorAll('.card')){
  if(card.querySelector('h3')?.textContent?.trim()!=='Wither')continue;
  const preview=card.querySelector('.preview');if(!preview||preview.querySelector('iframe'))continue;
  preview.classList.add('wither-3d-card');const frame=document.createElement('iframe');frame.className='wither-3d-frame';frame.title='3D Wither texture preview';frame.loading='lazy';frame.src='wither-model-viewer.html';preview.appendChild(frame);
  setTimeout(()=>{if(!preview.isConnected||preview.classList.contains('ready')||preview.querySelector('.wither-3d-error'))return;const label=document.createElement('span');label.className='wither-3d-error';label.textContent='3D unavailable (PNG fallback)';preview.appendChild(label)},8000);
 }}
 window.addEventListener('message',e=>{if(e.origin!==location.origin||!e.data||!String(e.data.type).startsWith('wither-3d-'))return;for(const frame of cards.querySelectorAll('iframe.wither-3d-frame')){if(frame.contentWindow!==e.source)continue;const preview=frame.parentElement;if(e.data.type==='wither-3d-ready'){preview.classList.add('ready');preview.querySelector('.wither-3d-error')?.remove()}else if(e.data.type==='wither-3d-error'){let label=preview.querySelector('.wither-3d-error');if(!label){label=document.createElement('span');label.className='wither-3d-error';preview.appendChild(label)}label.textContent='3D error: '+String(e.data.message||'unknown').slice(0,65)}}});
 new MutationObserver(update).observe(cards,{childList:true});update();
})();