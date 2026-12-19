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
      +'<div class="rule-bottom"><span>'+(rule.sourceUrl ? 'Official Gazette source' : rule.line ? 'Base source · line '+rule.line : 'Source reference')+'</span>'
      +'<div class="rule-links">'+(['4','6','17','18','19','22','35','37','39','42','45','49'].includes(rule.number) ? '<a href="#rule-guide-'+esc(rule.number)+'">Plain-language guide ↗</a>' : '')+sourceLinks(rule)+'</div></div></article>';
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
  .then(data => { rules = data.rules; forms = data.forms; renderRules(); renderForms(); })
  .catch(() => {
    $('#rule-count').textContent='Rule index unavailable';
    $('#rule-grid').textContent='The Rule index could not be loaded. Consult SOURCE_COVERAGE.md and the amendment register in the repository.';
    $('#form-count').textContent='Schedule index unavailable';
    $('#form-grid').textContent='Consult SOURCE_COVERAGE.md for the Schedule source index.';
  });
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

$('#form-search').addEventListener('input',renderForms);
$('#form-filters').addEventListener('click',event => {
  const button = event.target.closest('[data-schedule]');
  if (!button) return;
  schedule = button.dataset.schedule;
  $('#form-filters').querySelectorAll('[data-schedule]').forEach(item => item.classList.toggle('active',item===button));
  renderForms();
});
const situations = {
  'being-sued':{title:'You have received court papers',kind:'Action or application — identify the document first',body:'A summons commonly starts an action; a notice of motion commonly starts an application. They have different procedures. Read the document title, court, case number, date and method of service, relief sought and any stated response date. Do not assume the same response applies to every paper.',rules:[['Rule 4 — Service','4'],['Rule 17 — Summons','17'],['Rule 19 — Notice of intention to defend','19'],['Rule 6 — Applications','6']]},
  'summons':{title:'You have received a summons',kind:'Action proceedings',body:'A summons commonly commences an action and notifies the defendant of the claim and the opportunity to defend it. Read it with the particulars of claim and check the court, case number, service details and any stated response period.',rules:[['Rule 17 — Summons','17'],['Rule 4 — Service','4'],['Rule 19 — Notice to defend','19'],['Rule 18 — Pleadings','18']]},
  'application':{title:'You have received application papers',kind:'Application proceedings',body:'An application commonly asks the court for an order by notice of motion supported by affidavit evidence. Check whether it is opposed, ex parte or described as urgent, and identify the notice and supporting papers. Different application types may have different procedures.',rules:[['Rule 6 — Applications','6'],['Rule 4 — Service','4'],['Rule 4A — Delivery','4A']]},
  'notice-defend':{title:'You have received a notice of intention to defend',kind:'Action proceedings',body:'This notice communicates an intention to defend an action. It is not the plea and does not itself set out the full defence. Read the summons and the current Rule 19 together; do not infer a deadline from this summary.',rules:[['Rule 19 — Notice to defend','19'],['Rule 17 — Summons','17'],['Rule 22 — Plea','22']]},
  'plea':{title:'A plea or other pleading is in issue',kind:'Action proceedings',body:'A plea is a formal response to the particulars of claim. Pleadings define material allegations and responses; the exact sequence depends on the type of action and the papers already delivered.',rules:[['Rule 22 — Plea','22'],['Rule 18 — Pleadings generally','18'],['Rule 17 — Summons','17']]},
  'discovery':{title:'You have received a discovery request or notice',kind:'Action preparation',body:'Discovery is a formal process for identifying relevant documents and dealing with inspection or production. The applicable mechanism depends on the particular subrule, procedural posture, relevance and any privilege or possession/control issue.',rules:[['Rule 35 — Discovery','35'],['Rule 36 — Expert evidence','36'],['Rule 37 — Pre-trial','37']]},
  'pretrial':{title:'A pre-trial conference has been notified',kind:'Action preparation and case management',body:'A pre-trial conference helps prepare an action for trial and narrow or clarify matters in dispute. Check any agenda, minute, case-management direction and division-specific practice directive.',rules:[['Rule 37 — Pre-trial conference','37'],['Rule 37A — Judicial case management','37A'],['Rule 39 — Trial','39']]},
  'trial':{title:'A trial or hearing has been set down',kind:'Hearing stage',body:'A trial in an action ordinarily involves presentation and testing of evidence. An application is generally governed by its own papers-based procedure. A notice of set down gives hearing information but does not replace the Rules, directions or preparation requirements.',rules:[['Rule 39 — Trial','39'],['Rule 37 — Pre-trial','37'],['Rule 6 — Applications','6'],['Rule 62 — Documents','62']]},
  'starting':{title:'You want to understand how a civil case may begin',kind:'Choosing between procedural forms — not advice',body:'Many actions begin by summons; many applications begin by notice of motion and affidavits. The appropriate procedure depends on the nature of the dispute, relief sought, legislation and other circumstances. This guide does not recommend a route.',rules:[['Rule 17 — Summons','17'],['Rule 6 — Applications','6'],['Rule 18 — Pleadings','18']]},
  'documents':{title:'You are trying to understand court documents',kind:'General orientation',body:'Documents may commence proceedings, notify another party, define the case, disclose material, record evidence or communicate court directions. Identify the document title, court, case number, date, method of service and any response date.',rules:[['Rule 4 — Service','4'],['Rule 4A — Delivery','4A'],['Rule 17 — Summons','17'],['Rule 18 — Pleadings','18'],['Rule 6 — Applications','6']]},
  'ejustice':{title:'You need to file or receive documents electronically',kind:'Electronic process — conditional application',body:'Rules 1A and 1B govern e-Justice where the system is operational. They do not mean every court or matter necessarily uses the platform. Conventional service and delivery rules remain relevant; check the relevant court and current Gazette text.',rules:[['Rule 1A — Application of e-Justice','1A'],['Rule 1B — E-Justice system','1B'],['Rule 4A — Delivery of documents','4A'],['Rule 62 — Filing and inspection','62']]},
  'evidence':{title:'You need to understand evidence',kind:'Evidence and preparation',body:'Evidence may include documents, witness testimony and expert opinion. Discovery, inspection, expert procedures and trial preparation are distinct processes; applicability depends on whether the matter is an action or application and on the issues.',rules:[['Rule 35 — Discovery','35'],['Rule 36 — Expert testimony','36'],['Rule 37 — Pre-trial','37'],['Rule 39 — Trial','39']]},
  'judgment':{title:'A judgment or court order has been made',kind:'Post-judgment process',body:'Obtain and read the exact written order, note when it was granted and served, and identify precisely what it requires. Enforcement, suspension, rescission, variation and appeal are different procedures. Time limits may be strict and depend on the applicable route.',rules:[['Rule 42 — Variation and rescission','42'],['Rule 45 — Execution','45'],['Rule 45A — Suspension','45A'],['Rule 49 — Civil appeals','49']]},
  'execution':{title:'You have received execution or sheriff papers',kind:'Post-judgment enforcement',body:'Execution is a process for enforcing an order. The procedure differs for movable and immovable property, and residential immovable property has additional safeguards. Read the underlying judgment, writ or warrant and all notices.',rules:[['Rule 45 — General and movables','45'],['Rule 46 — Immovable property','46'],['Rule 46A — Residential property','46A'],['Rule 68 — Sheriff tariff','68']]},
  'rescission':{title:'You are considering whether an order can be rescinded or varied',kind:'Post-judgment remedy',body:'Rule 42 provides specified grounds for rescission or variation; it is not a general appeal mechanism. Other sources of jurisdiction may also be relevant. The exact order, grounds and procedural history must be checked.',rules:[['Rule 42 — Variation and rescission','42'],['Rule 31 — Default judgment','31'],['Rule 49 — Civil appeals','49'],['Rule 53 — Reviews','53']]},
  'appeal':{title:'You want to understand an appeal or review',kind:'Post-decision challenge',body:'An appeal, rescission and review are distinct. For a civil High Court appeal, first check whether leave is required and the date of the order or later reasons: Rule 49 generally provides a 15-day leave-application route, with a separate 10-day reasons-request period where the order requires a request. If leave to appeal to a full court is granted, the notice period is generally 20 days; a cross-appeal has a 10-day route. The appellant ordinarily applies to set the appeal down within 60 days; if the appellant does not, the respondent may apply in the following 10 days. If neither party applies, the appeal is deemed to have lapsed. Record delivery, e-Justice availability and heads-of-argument deadlines also matter. Since 3 July 2026, security for appeal costs is application-based and requires good cause; it is not automatic. Under Rule 1, periods expressed in days in the Uniform Rules are computed in court days (excluding Saturdays, Sundays and public holidays), unless the context indicates otherwise. Rule 27 separately provides a general good-cause route for extension, abridgment and condonation; Rule 49 also contains specific extension routes.',rules:[['Rule 49 — Civil appeals from the High Court','49'],['Rule 42 — Rescission / variation','42'],['Rule 53 — Reviews','53'],['Rule 50 — Appeals from magistrates’ courts','50']]},
  'costs':{title:'You want to understand fees and costs',kind:'Costs and tariffs',body:'Court fees, sheriff charges and legal practitioner costs are distinct categories. The applicable tariff version, work performed and circumstances matter. This catalogue is not a fee calculator.',rules:[['Rule 67 — Court fees','67'],['Rule 68 — Sheriff tariff','68'],['Rule 69 — Legal practitioner tariff','69'],['Rule 70 — Taxation and attorney fees','70']]},
  'criminal':{title:'You are looking for criminal-procedure rules',kind:'Criminal procedure — separate body of law',body:'The Uniform Rules include provisions for specified High Court criminal proceedings but are not a complete guide to criminal law or the Criminal Procedure Act. Identify the court and type of criminal matter before relying on a provision.',rules:[['Rule 54 — Criminal proceedings – High Court','54'],['Rule 55 — Circuit Court','55'],['Rule 56 — General','56']]}
};
const situationSelect = $('#situation-select'), situationResult = $('#situation-result');
if (situationSelect && situationResult) situationSelect.addEventListener('change',() => {
  const item = situations[situationSelect.value];
  if (!item) { situationResult.innerHTML='<p>Select a situation to see a plain-language starting point and links to relevant Rules.</p>'; return; }
  situationResult.innerHTML = '<span class="finder-kind">'+esc(item.kind)+'</span><h4>'+esc(item.title)+'</h4><p>'+esc(item.body)+'</p><div>'
    +item.rules.map(rule => '<a href="#rules" data-rule-search="'+esc(rule[1])+'">'+esc(rule[0])+' ↗</a>').join('')
    +'</div><p class="finder-caution">Starting points only. Check the actual document, current Rule, amendments, court order and applicable directives. This is not a recommendation about what to file or a determination of your legal position.</p>';
});
document.querySelectorAll('a[href^="#"]').forEach(link => link.addEventListener('click',event => {
  const target = document.querySelector(link.getAttribute('href'));
  if (!target) return;
  event.preventDefault();
  target.scrollIntoView({behavior:matchMedia('(prefers-reduced-motion:reduce)').matches?'auto':'smooth'});
  history.replaceState(null,'',location.pathname+location.search+link.getAttribute('href'));
}));
})();