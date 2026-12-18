'use strict';

const assert = require('node:assert/strict');
const { chromium } = require('playwright');

(async () => {
  const browser = await chromium.launch({ headless: true });
  const page = await browser.newPage({ viewport: { width: 1440, height: 900 } });
  const siteUrl = process.env.SITE_URL || 'http://127.0.0.1:8000/';
  const pageErrors = [];
  page.on('pageerror', error => pageErrors.push(error.message));

  try {
    await page.goto(siteUrl, { waitUntil: 'networkidle' });
    await page.waitForFunction(() => {
      const rules = document.querySelector('#rule-grid');
      const forms = document.querySelector('#form-grid');
      return rules && forms &&
        !rules.textContent.includes('Preparing directory') &&
        !forms.textContent.includes('Loading Schedule index');
    }, { timeout: 15000 });

    assert.equal(await page.locator('main').count(), 1, 'one main landmark is required');
    assert.equal(await page.locator('#rule-search').getAttribute('aria-label') !== null, true);
    assert.equal(await page.locator('#form-search').getAttribute('aria-label') !== null, true);
    assert.ok(await page.locator('label[for="situation-select"]').count(),
      'situation selector must have an associated label');

    // Pointer and keyboard operation of the navigation dialog.
    const menuButton = page.locator('#menu-btn');
    const menu = page.locator('#menu');
    await menuButton.click();
    assert.equal(await menuButton.getAttribute('aria-expanded'), 'true');
    assert.equal(await menu.getAttribute('aria-hidden'), 'false');
    assert.equal(await page.evaluate(() => document.activeElement.id), 'menu-search');
    await page.keyboard.press('Tab');
    assert.equal(await page.evaluate(() => document.querySelector('#menu').contains(document.activeElement)),
      true, 'Tab from the menu search must remain within the navigation dialog');
    await page.keyboard.press('Escape');
    assert.equal(await menuButton.getAttribute('aria-expanded'), 'false');
    assert.equal(await page.evaluate(() => document.activeElement.id), 'menu-btn',
      'closing the menu must restore focus to its trigger');

    // Open and close the same dialog without pointer input.
    await menuButton.focus();
    await page.keyboard.press('Enter');
    assert.equal(await menuButton.getAttribute('aria-expanded'), 'true');
    await page.keyboard.press('Escape');
    assert.equal(await menuButton.getAttribute('aria-expanded'), 'false');

    // Confirm the live Rule and Schedule indexes are populated and searchable.
    await page.locator('#rule-search').fill('49');
    assert.match(await page.locator('#rule-grid').innerText(), /49/,
      'Rule search should return Rule 49');
    await page.locator('#form-search').fill('16B');
    assert.match(await page.locator('#form-grid').innerText(), /16B/,
      'Schedule search should return Form 16B');

    // Confirm the procedural situation finder produces a result.
    await page.locator('#situation-select').selectOption('summons');
    assert.ok((await page.locator('#situation-result').innerText()).trim().length > 0,
      'situation finder should render a result');

    // Mobile layout must not introduce page-level horizontal scrolling.
    await page.setViewportSize({ width: 390, height: 844 });
    await page.locator('#rule-search').fill('');
    const overflow = await page.evaluate(() => ({
      viewport: document.documentElement.clientWidth,
      content: document.documentElement.scrollWidth
    }));
    assert.ok(overflow.content <= overflow.viewport + 1,
      `mobile horizontal overflow: ${overflow.content}px content in ${overflow.viewport}px viewport`);

    assert.deepEqual(pageErrors, [], 'page JavaScript errors were reported');
    console.log('Browser audit passed: desktop/mobile, menu pointer/keyboard, focus restoration, Rule/Form search, situation finder, and no page-level mobile overflow.');
  } finally {
    await browser.close();
  }
})().catch(error => {
  console.error(error);
  process.exitCode = 1;
});
