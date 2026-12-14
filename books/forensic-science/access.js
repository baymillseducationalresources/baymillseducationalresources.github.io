// Edition-specific convenience gate; NOT authentication. Public asset URLs can bypass it.
const form=document.querySelector('#gate'), input=document.querySelector('#code'), full=document.querySelector('#full'), message=document.querySelector('#message');
form.addEventListener('submit',e=>{e.preventDefault();if(input.value.trim().toUpperCase()==='FS36-Q7M4'){full.hidden=false;message.textContent='Course files are open.';full.querySelector('h2').scrollIntoView({block:'start'});}else{full.hidden=true;message.textContent='That code does not match. Check the code printed in your manual.';}});
document.querySelector('#lock').addEventListener('click',()=>{full.hidden=true;input.value='';message.textContent='Course files closed.';input.focus();});
