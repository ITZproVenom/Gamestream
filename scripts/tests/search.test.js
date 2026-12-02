const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const source = fs.readFileSync(process.argv[2], 'utf8');
const gameId = '9ABCDEF12345';
const title = { innerText: 'Test Game' };
const card = {
    closest: () => null,
    getAttribute: key => key === 'data-product-id' ? gameId : null,
    querySelector: selector => selector.includes('-title') ? title : null
};
const link = href => ({ href, innerText: 'Test Game', querySelector: () => null });
function search(cards, links) {
    const sent = [];
    let scan;
    const root = {
        innerText: 'Test Game',
        querySelectorAll: selector => selector === '[data-product-id]' ? cards : links
    };
    vm.runInNewContext(source, {
        window: { webkit: { messageHandlers: { gamestream: { postMessage: msg => sent.push(msg) } } } },
        location: { href: 'https://www.xbox.com/en-IN/play/search?q=Test+Game' },
        document: { body: root, querySelector: () => root },
        URL,
        MutationObserver: class { observe() {} },
        setInterval: callback => { scan = callback; return 1; },
        clearInterval: () => {}
    });
    for (let i = 0; i < 29; i++) scan();
    return sent.at(-1);
}

const classic = link('/play/games/test-game/' + gameId);
const localized = link('/en-IN/play/games/test-game/' + gameId);
const wrongHost = link('https://example.com/en-IN/play/games/test-game/' + gameId);
for (const [name, cards, links, expected] of [
    ['product card', [card], [], 1],
    ['classic link', [], [classic], 1],
    ['localized link', [], [localized], 1],
    ['duplicate card and link', [card], [localized], 1],
    ['foreign link', [], [wrongHost], 0]
]) {
    const result = search(cards, links);
    assert.equal(result.status, expected ? 'results' : 'error', name);
    assert.equal(result.items.length, expected, name);
    if (expected) assert.equal(result.items[0].id, gameId, name);
    console.log('ok ' + name);
}
