(()=>{const r=document.documentElement,s=localStorage.getItem('theme');if(s)r.dataset.theme=s;
const t=document.getElementById('theme');t&&t.addEventListener('click',()=>{const d=r.dataset.theme==='dark'||(!r.dataset.theme&&matchMedia('(prefers-color-scheme: dark)').matches);r.dataset.theme=d?'light':'dark';localStorage.setItem('theme',r.dataset.theme)});
const y=document.getElementById('yr');if(y)y.textContent=new Date().getFullYear();
const c=document.getElementById('copy');c&&c.addEventListener('click',()=>{navigator.clipboard.writeText(location.href);c.textContent='✅ Copied'});
const q=document.getElementById('q');if(!q)return;let f=new URLSearchParams(location.search).get('cat')||'all';
const chips=[...document.querySelectorAll('.chip')],cards=[...document.querySelectorAll('#list .card')],none=document.getElementById('none');
function run(){const v=q.value.trim().toLowerCase();let n=0;cards.forEach(k=>{const ok=(f==='all'||k.dataset.cat===f)&&(!v||k.dataset.text.includes(v));k.hidden=!ok;if(ok)n++});none.hidden=n>0;chips.forEach(ch=>ch.classList.toggle('on',ch.dataset.f===f))}
chips.forEach(ch=>ch.addEventListener('click',()=>{f=ch.dataset.f;run()}));q.addEventListener('input',run);run()})();
