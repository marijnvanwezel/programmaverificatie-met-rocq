import { JsCoq } from './node_modules/jscoq/jscoq.js';

const rocq = await JsCoq.start(['.jsrocq'], {
  backend: 'wa', prelaunch: true, focus: false, all_pkgs: ['coq'],
  links: { scratchpad: './scratchpad.html' },
  init_pkgs: ['init', 'coq-base', 'coq-arith', 'coq-collections'],
  init_import: ['Coq.Bool.Bool', 'Coq.Arith.PeanoNat', 'Coq.Lists.List']
});

// Disable hiding the goals panel
document.getElementById('hide-panel').remove();
rocq.layout.toggle = () => {};
