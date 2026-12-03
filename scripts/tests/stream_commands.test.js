const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');

const script = fs.readFileSync(process.argv[2], 'utf8');

function page(options = {}) {
    let mounted = false;
    const properties = new Map();
    const reports = [];
    const node = {
        classList: { contains: () => false },
        style: { setProperty: (name, value) => properties.set(name, value) },
        getBoundingClientRect: () => ({ left: 0, top: 0, width: 380, height: 240 })
    };
    const sandbox = {
        window: { webkit: { messageHandlers: { gamestream: { postMessage: report => reports.push(report) } } } },
        setInterval() {},
        document: {
            querySelector(selector) {
                if (selector === '.bx-header-settings-button') {
                    return options.header ? { click: () => { mounted = true; } } : null;
                }
                return selector.startsWith('.bx-navigation-dialog') && mounted ? node : null;
            }
        }
    };
    if (options.api) {
        sandbox.SettingsDialog = {
            getInstance() {
                if (options.broken) throw new TypeError();
                return { show() { mounted = !options.unmounted; } };
            }
        };
    }
    vm.runInNewContext(script, sandbox);
    return { command: sandbox.window.__gsCommand, properties, reports };
}

const missing = page();
assert.equal(missing.command('bxMenu'), false);
assert.equal(missing.command('bxVisible'), false);
console.log('A missing Better xCloud script does not claim to open.');

const unmounted = page({ api: true, unmounted: true });
assert.equal(unmounted.command('bxMenu'), false);
console.log('A dialog call that renders no settings does not claim to open.');

const mounted = page({ api: true });
assert.equal(mounted.command('bxMenu'), true);
assert.equal(mounted.command('bxVisible'), true);
assert.equal(mounted.properties.get('position'), 'fixed');
console.log('A mounted Better xCloud dialog is brought into view.');

const fallback = page({ api: true, broken: true, header: true });
assert.equal(fallback.command('bxMenu'), true);
assert.equal(fallback.reports[0].detail, 'dialog API: TypeError');
console.log('A broken dialog API falls back to the script’s own button.');
