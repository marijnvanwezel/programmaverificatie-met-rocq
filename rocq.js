import { JsCoq } from './node_modules/jscoq/jscoq.js';

const coq = await JsCoq.start(['.jscoq'], {
  backend: 'wa', prelaunch: true, focus: false, all_pkgs: ['coq'],
  init_pkgs: ['init', 'coq-base', 'coq-arith', 'coq-collections'],
  init_import: ['Coq.Bool.Bool', 'Coq.Arith.PeanoNat', 'Coq.Lists.List']
});

// Disable hiding the goals panel
document.getElementById('hide-panel').remove();
coq.layout.toggle = () => {};

coq.layout.splashLinks = () => {
  // const link = document.createElement('a');
  // link.textContent = 'Snelhulp';
  // link.href = './node_modules/jscoq/docs/quick-help.html';
  // link.onclick = event => { event.preventDefault(); coq.layout.showHelp(); };

  // const balk = document.createElement('p');
  // balk.className = 'quick-links';
  // balk.append(link);
  // document.querySelector('#goal-text .splash-below')?.prepend(balk);
};
