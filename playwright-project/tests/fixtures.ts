import { test as base, expect } from '@playwright/test';
import os from 'node:os';
import { LoginPage } from '../pages/LoginPage';
import { ShopPage } from '../pages/ShopPage';

export const test = base.extend<{ loginPage: LoginPage; shop: ShopPage; environmentRecord: void }>({
  loginPage: async ({ page }, use) => { await use(new LoginPage(page)); },
  shop: async ({ page }, use) => { await use(new ShopPage(page)); },
  environmentRecord: [async ({ browser }, use, testInfo) => {
    await testInfo.attach('environment', {
      body: Buffer.from(JSON.stringify({
        recordedAt: new Date().toISOString(),
        os: `${os.type()} ${os.release()} ${os.arch()}`,
        node: process.version,
        browser: browser.browserType().name(),
        browserVersion: browser.version(),
        playwright: require('@playwright/test/package.json').version,
        viewport: testInfo.project.use.viewport,
        baseURL: testInfo.project.use.baseURL,
      }, null, 2)),
      contentType: 'application/json',
    });
    await use();
  }, { auto: true }],
});

export { expect };
