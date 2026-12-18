(()=> {
'use strict';
const $ = (selector, root=document) => root.querySelector(selector);
const esc = value => String(value).replace(/[&<>"']/g, char => ({
  '&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'
}[char]));
const menu = $('#menu');
const trigger = $('#menu-btn');
const backdrop = $('#menu-backdrop');
const menuSearch = $('#menu-search');
const menuEmpty = $('#menu-search-empty');
let previousOverflow = '';

function openMenu() {
  previousOverflow = document.body.style.overflow;
  menu.inert = false;
  menu.classList.add('open');
  menu.setAttribute('aria-hidden','false');
  trigger.setAttribute('aria-expanded','true');
  backdrop.hidden = false;
  document.body.style.overflow = 'hidden';
  menuSearch.focus();
}
function closeMenu() {
  menu.classList.remove('open');
  menu.inert = true;
  menu.setAttribute('aria-hidden','true');
  trigger.setAttribute('aria-expanded','false');
  backdrop.hidden = true;
  document.body.style.overflow = previousOverflow;
  trigger.focus();
}
trigger.addEventListener('click', () => menu.classList.contains('open') ? closeMenu() : openMenu());
$('#menu-close').addEventListener('click', closeMenu);
backdrop.addEventListener('click', closeMenu);
document.addEventListener('keydown', event => {
  if (event.key === 'Escape' && menu.classList.contains('open')) closeMenu();
  if (event.key === 'Tab' && menu.classList.contains('open')) {
    const focusable = [...menu.querySelectorAll('button:not([hidden]),input:not([hidden]),a[href]:not([hidden])')]
      .filter(element => element.getClientRects().length);
    const first = focusable[0], last = focusable[focusable.length-1];
    if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
    else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
  }
  if (event.key === '/' && !['INPUT','TEXTAREA','SELECT'].includes(document.activeElement.tagName)
      && !event.ctrlKey && !event.metaKey && !event.altKey) {
    event.preventDefault();
    $('#rule-search').focus();
  }
  if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === 'k') {
    event.preventDefault();
    if (!menu.classList.contains('open')) openMenu();
    else menuSearch.focus();
  }
});
menu.querySelectorAll('.menu-links a').forEach(link => link.addEventListener('click', closeMenu));
menuSearch.addEventListener('input', event => {
  const query = event.target.value.trim().toLowerCase();
  let visible = 0;
  menu.querySelectorAll('.menu-links a').forEach(link => {
    link.hidden = !link.textContent.toLowerCase().includes(query);
    if (!link.hidden) visible++;
  });
  menuEmpty.hidden = visible !== 0;
});

let rules = [], filter = 'all';
const groups = {
  court:['1','1A','1B','2','3','3A','4','4A','5','6','7','8','9'],
  pleadings:['10','10A','11','12','13','14','15','16','16A','17','18','19','20','21','22','23','24','25','26','27','28','29','30','30A'],
  trial:['31','32','33','34','34A','35','36','37','37A','37B','38','38A','39','40','41','41A','42','43','44','45','45A','46','46A','47','47A','48'],
  appeals:['49','49A','50','51','52','53'],
  criminal:['54','55','56'],
  costs:['57','57A','58','59','60','61','62','63','64','64A','65','66','67','67A','68','68A','69','70','71']
};
const aliases = [
  ['being sued',['17','19','22']],['sued',['17','19']],['served',['4','4A']],
  ['service',['4','4A','1B']],['sheriff',['4','45','46','68']],
  ['summons',['17','1B']],['defend',['19','22']],['answer a claim',['19','22']],
  ['court papers',['4','4A','17','18','19']],['deliver documents',['4A','1B']],
  ['electronic filing',['1A','1B']],['e-justice',['1A','1B']],['online court',['1A','1B']],
  ['file documents',['1B','62']],['filing',['1B','62']],['application',['6']],
  ['motion',['6']],['affidavit',['6']],['pleading',['18','20','22']],
  ['discovery',['35']],['documents',['35','62']],['expert',['36']],
  ['pre trial',['37','37A']],['pre-trial',['37','37A']],['hearing',['6','39']],
  ['trial',['39']],['judgment',['31','32','42']],['default judgment',['31']],
  ['summary judgment',['32']],['set aside',['42']],['rescind',['42']],
  ['execution',['45','46','46A']],['eviction',['46A']],['appeal',['49','50','51','52']],
  ['review',['53']],['mediation',['41A']],['settlement',['34','41','41A']],
  ['court fees',['67']],['sheriff fees',['68']],['legal costs',['67A','69','70']],
  ['attorney fees',['69','70']],['tariff',['67','68','68A','69','70']],
  ['criminal case',['54','55','56']],['criminal subpoena',['54']],
  ['curator',['57','57A']],['translation',['59','60']],['interpreter',['59','60','61']]
];
function updateQuery(value) {
  const params = new URLSearchParams(location.search);
  if (value) params.set('q',value); else params.delete('q');
  params.delete('rule');
  const next = location.pathname + (params.toString() ? '?' + params.toString() : '') + location.hash;
  history.replaceState(null,'',next);
}
function matchesAlias(query, number) {
  return aliases.some(([term, numbers]) => query.includes(term) && numbers.includes(number));
}
function sourceLinks(rule) {
  const links = [];
  if (rule.sourceUrl) links.push({url:rule.sourceUrl,label:rule.sourceLabel || 'Official Gazette'});
  else if (rule.line) links.push({
    url:'https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L'+rule.line,
    label:'Base text'
  });
  if (Array.isArray(rule.amendments)) rule.amendments.forEach(item => links.push(item));
  return links.map(item => '<a href="'+esc(item.url)+'" target="_blank" rel="noopener noreferrer">'+esc(item.label)+' ↗</a>').join('');
}
function renderRules() {
  const query = $('#rule-search').value.toLowerCase().trim();
  const items = rules.filter(rule => {
    if (filter !== 'all' && !groups[filter].includes(rule.number)) return false;
    const haystack = (rule.number+' '+rule.title+' '+rule.coverage+' '+(rule.sourceNote||'')).toLowerCase();
    return !query || haystack.includes(query) || matchesAlias(query,rule.number);
  });
  $('#rule-count').textContent = items.length+' of '+rules.length+' Rule identifiers';
  $('#clear').hidden = !query;
  $('#rule-grid').innerHTML = items.length ? items.map(rule => {
    const coverageTitle = rule.coverage === 'Amendment overlay'
      ? 'Added or changed by a later Gazette instrument; see the source link.'
      : 'Indicates the extent of this project’s formal model, not the legal force of the Rule.';
    return '<article class="rule-card" id="rule-'+esc(rule.number)+'">'
      +'<div class="rule-top"><span class="rule-num">RULE '+esc(rule.number)+'</span>'
      +'<span class="coverage" title="'+esc(coverageTitle)+'">'+esc(rule.coverage)+'</span></div>'
      +'<h3>'+esc(rule.title)+'</h3>'
      +(rule.sourceNote ? '<p class="rule-note">'+esc(rule.sourceNote)+'</p>' : '')
      +'<div class="rule-bottom"><span>'+(rule.line ? 'Base source · line '+rule.line : 'Amendment source')+'</span>'
      +'<div class="rule-links">'+sourceLinks(rule)+'</div></div></article>';
  }).join('') : '<div class="loading-card">No matching Rules found. Try a number (such as 17), a subject (such as summons), or a phrase (such as being sued). You can also remove a category filter.</div>';
}
function setRuleQuery(value, updateUrl=true) {
  $('#rule-search').value = value;
  filter = 'all';
  $('#filters').querySelectorAll('[data-filter]').forEach(button => button.classList.toggle('active',button.dataset.filter==='all'));
  renderRules();
  if (updateUrl) updateQuery(value);
}
const initialParams = new URLSearchParams(location.search);
const initialQuery = initialParams.get('q') || initialParams.get('rule') || '';
$('#rule-search').value = initialQuery;
fetch('./assets/data/rules.json')
  .then(response => { if (!response.ok) throw new Error('HTTP '+response.status); return response.json(); })
  .then(data => { rules = data.rules; renderRules(); })
  .catch(() => { $('#rule-count').textContent='Rule index unavailable'; $('#rule-grid').textContent='The Rule index could not be loaded. Consult SOURCE_COVERAGE.md and the amendment register in the repository.'; });
$('#rule-search').addEventListener('input', () => { renderRules(); updateQuery($('#rule-search').value.trim()); });
$('#clear').addEventListener('click', () => { setRuleQuery(''); $('#rule-search').focus(); });
$('#filters').addEventListener('click', event => {
  const button = event.target.closest('[data-filter]');
  if (!button) return;
  filter = button.dataset.filter;
  $('#filters').querySelectorAll('[data-filter]').forEach(item => item.classList.toggle('active',item===button));
  renderRules();
});
document.addEventListener('click', event => {
  const link = event.target.closest('[data-rule-search]');
  if (link) setRuleQuery(link.dataset.ruleSearch);
});

let forms = [], schedule = 'all';
function renderForms() {
  const query = $('#form-search').value.toLowerCase().trim();
  const items = forms.filter(form => (schedule==='all' || form.schedule===schedule)
    && (form.number+' '+form.schedule+' '+(form.source||'')).toLowerCase().includes(query));
  $('#form-count').textContent = items.length+' of '+forms.length+' form identities';
  $('#form-grid').innerHTML = items.length ? items.map(form => {
    const href = form.number==='16B'
      ? 'https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/forms/FORM_16B_CRIMINAL_SUBPOENA.md'
      : 'https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L'+form.line;
    return '<a class="form-item" href="'+href+'" target="_blank" rel="noopener noreferrer">'
      +'<span>'+(form.schedule==='first'?'FIRST SCHEDULE':'SECOND SCHEDULE')+'</span>'
      +'<strong>FORM '+esc(form.number)+'</strong>'
      +'<small>'+(form.number==='16B'?'2026 amendment overlay':(form.line?'Base source · line '+form.line:'Source reference'))+' ↗</small></a>';
  }).join('') : '<p class="form-empty">No forms match this search. Try a form number such as 16A or 16B.</p>';
}
fetch('./assets/data/rules.json')
  .then(response => { if (!response.ok) throw new Error('HTTP '+response.status); return response.json(); })
  .then(data => { forms = data.forms; renderForms(); })
  .catch(() => { $('#form-count').textContent='Schedule index unavailable'; $('#form-grid').textContent='Consult SOURCE_COVERAGE.md for the Schedule source index.'; });
$('#form-search').addEventListener('input',renderForms);
$('#form-filters').addEventListener('click',event => {
  const button = event.target.closest('[data-schedule]');
  if (!button) return;
  schedule = button.dataset.schedule;
  $('#form-filters').querySelectorAll('[data-schedule]').forEach(item => item.classList.toggle('active',item===button));
  renderForms();
});
const situations = {
  'being-sued':{title:'You have received court papers',body:'First identify exactly what document you received, the court named on it, the case number, the date and how it was served. In an action, a summons may require a notice of intention to defend; in an application, the notice of motion will state the relief sought and response procedure. Do not assume the same response applies to every document.',rules:[['Rule 4 — Service','4'],['Rule 17 — Summons','17'],['Rule 19 — Notice of intention to defend','19'],['Rule 6 — Applications','6']]},
  'starting':{title:'You want to start a civil case',body:'The first question is what kind of proceeding is appropriate. Many actions begin by summons; many applications begin by notice of motion and affidavits. The correct route depends on the nature of the dispute, the relief sought and other law—not simply personal preference.',rules:[['Rule 17 — Summons','17'],['Rule 6 — Applications','6'],['Rule 10 — Joinder of parties','10'],['Rule 16 — Representation','16'],['Rules 1A and 1B — e-Justice','1B']]},
  'ejustice':{title:'You need to file or receive documents electronically',body:'The e-Justice Rules govern electronic filing, service, case-file access and related court processes where the system is operational. They also preserve a role for conventional paper-based processes in specified circumstances. Do not assume every High Court or every case is using the system in the same way; check the court and the current Rule text.',rules:[['Rule 1A — When e-Justice applies','1A'],['Rule 1B — E-Justice system','1B'],['Rule 4A — Delivery of documents','4A'],['Rule 62 — Filing and inspection','62']]},\n  'documents':{title:'You are trying to understand court documents',body:'Court documents have different functions: some start proceedings, some notify the other side, some set out the parties’ cases, and others record evidence or court directions. Read the heading, case number, issuing court, relief requested and any response date carefully. Electronic filing and service are also addressed in the e-Justice Rules.',rules:[['Rule 4 — Service','4'],['Rule 4A — Delivery of documents','4A'],['Rule 1A — When e-Justice applies','1A'],['Rule 1B — E-Justice system','1B'],['Rule 18 — Pleadings','18']]},
  'evidence':{title:'You need to understand evidence',body:'Evidence may include documents, witness testimony and expert opinion. The Rules contain procedures for disclosure and inspection of documents, examinations and expert witnesses. Which procedures apply depends on whether the matter is an action or application and on the issues in dispute.',rules:[['Rule 35 — Discovery and documents','35'],['Rule 36 — Examinations and expert testimony','36'],['Rule 37 — Pre-trial conference','37'],['Rule 38 — Procuring evidence','38']]},
  'hearing':{title:'You want to know what happens at a hearing or trial',body:'An application is commonly decided on affidavit evidence and argument. A trial generally involves the presentation and testing of evidence before the court. The process, hearing date and preparation requirements depend on the type of case and directions made by the court.',rules:[['Rule 6 — Applications','6'],['Rule 37 — Pre-trial conference','37'],['Rule 37A — Judicial case management','37A'],['Rule 39 — Trial','39']]},
  'judgment':{title:'A judgment or order has been made',body:'Obtain and read the exact written order, note when it was granted and served, and identify what it requires. Different procedures may apply to enforcement, suspension, variation, rescission or appeal. Time limits can be strict; the correct route is fact-sensitive.',rules:[['Rule 42 — Variation and rescission','42'],['Rule 45 — Execution against movables / general','45'],['Rule 46 — Execution against immovable property','46'],['Rule 45A — Suspension of orders','45A']]},
  'appeal':{title:'You want to challenge a decision',body:'An appeal and a review are not interchangeable. An appeal follows the statutory and procedural route for challenging a decision on appeal; a review concerns the lawfulness or procedural validity of a decision or proceeding. The available route and deadlines depend on the decision and governing law.',rules:[['Rule 49 — Civil appeals from the High Court','49'],['Rule 50 — Civil appeals from magistrates’ courts','50'],['Rule 53 — Reviews','53'],['Rule 42 — Rescission / variation','42']]},
  'costs':{title:'You want to understand fees and costs',body:'Court fees, sheriff charges and legal practitioner costs are different categories. The Rules and tariffs may govern particular charges, but the amount payable depends on the applicable tariff version, work performed and circumstances. The catalogue is not a fee calculator.',rules:[['Rule 67 — Court fees','67'],['Rule 68 — Sheriff tariff','68'],['Rule 69 — Legal practitioner tariff','69'],['Rule 70 — Taxation and attorney fees','70']]},
  'criminal':{title:'You are looking for criminal-procedure rules',body:'The Uniform Rules of Court principally concern High Court procedure and include specific provisions for certain criminal proceedings. They are not a complete guide to criminal law or the Criminal Procedure Act. Identify the court and type of criminal matter before relying on a particular provision.',rules:[['Rule 54 — Criminal proceedings in the High Court','54'],['Rule 55 — Criminal proceedings – Circuit Court','55'],['Rule 56 — Criminal proceedings – General','56']]}
};
const situationSelect = $('#situation-select'), situationResult = $('#situation-result');
if (situationSelect && situationResult) situationSelect.addEventListener('change',() => {
  const item = situations[situationSelect.value];
  if (!item) { situationResult.innerHTML='<p>Select a situation to see a plain-language starting point and links to relevant Rules.</p>'; return; }
  situationResult.innerHTML = '<h4>'+esc(item.title)+'</h4><p>'+esc(item.body)+'</p><div>'
    +item.rules.map(rule => '<a href="#rules" data-rule-search="'+esc(rule[1])+'">'+esc(rule[0])+' ↗</a>').join('')
    +'</div><p class="finder-caution">Starting points only. This is not a recommendation about what you should file or a determination of your legal position.</p>';
});
document.querySelectorAll('a[href^="#"]').forEach(link => link.addEventListener('click',event => {
  const target = document.querySelector(link.getAttribute('href'));
  if (!target) return;
  event.preventDefault();
  target.scrollIntoView({behavior:matchMedia('(prefers-reduced-motion:reduce)').matches?'auto':'smooth'});
  history.replaceState(null,'',location.pathname+location.search+link.getAttribute('href'));
}));
})();