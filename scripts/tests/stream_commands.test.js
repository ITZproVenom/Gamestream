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
        getBoundingClientRect: () => ({ left: 0, top: 0, right: 380, bottom: 240, width: 380, height: 240 })
    };
    const sandbox = {
        window: { location: { hostname: options.host || "www.xbox.com", pathname: options.path || "/en-US/play/launch/game/id" }, __gsBxInstalled: !!options.installed, getComputedStyle: () => ({ visibility: "visible", display: options.hidden ? "none" : "block" }), webkit: { messageHandlers: { gamestream: { postMessage: report => reports.push(report) } } } },
        setInterval() {},
        document: {
            querySelector(selector) {
                if (selector === ".bx-reload-overlay") return options.failed ? {} : null;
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

const preview = page({ api: true, host: 'play.xbox.com', path: '/stream/id/game' });
assert.equal(preview.command('bxStatus'), 'unsupported-site');
assert.equal(preview.command('bxMenu'), false);
console.log('The new Xbox site is not mistaken for a working Better xCloud client.');
const failed = page({ installed: true, failed: true });
assert.equal(failed.command('bxStatus'), 'startup-failed');
assert.equal(failed.command('bxMenu'), false);
console.log('Initialization failure is distinguished from a missing script.');
assert.equal(missing.command('bxStatus'), 'missing-script');
const hidden = page({ api: true, hidden: true });
assert.equal(hidden.command('bxMenu'), false);
assert.equal(hidden.command('bxVisible'), false);
console.log('An invisible menu is never reported as open.');
