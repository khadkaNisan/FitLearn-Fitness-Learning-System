// FitLearn progressive enhancement only. No security logic here.
(function(){document.addEventListener('DOMContentLoaded',function(){
  document.querySelectorAll('[data-confirm]').forEach(function(el){el.addEventListener('click',function(e){if(!confirm(el.getAttribute('data-confirm')))e.preventDefault();});});
  document.querySelectorAll('.prog > div[data-w]').forEach(function(el){var w=parseInt(el.getAttribute('data-w'),10)||0;el.style.width='0%';setTimeout(function(){el.style.transition='width .6s';el.style.width=Math.max(0,Math.min(100,w))+'%';},60);});
  document.querySelectorAll('[data-pw-toggle]').forEach(function(btn){btn.addEventListener('click',function(){var t=document.getElementById(btn.getAttribute('data-pw-toggle'));if(t)t.type=t.type==='password'?'text':'password';});});
});})();
