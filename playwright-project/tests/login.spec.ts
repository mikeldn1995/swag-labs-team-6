import { test, expect } from './fixtures';
import { accounts, errors, invalidCredentials, missingCredentials } from '../test-data/swag-labs';

test.beforeEach(async ({ loginPage }) => { await loginPage.open(); });

test('TC-LP01 | valid standard login opens Products', async ({ page, loginPage, shop }) => {
  await loginPage.login(accounts.standard.username, accounts.standard.password);
  await shop.expectInventory();
  await expect(page.getByTestId('error')).toHaveCount(0);
});

// Every generated test receives a new Playwright browser context.
for (const credentials of invalidCredentials) {
  test(`TC-LP02 | rejects ${credentials.label}`, async ({ loginPage }) => {
    await loginPage.login(credentials.username, credentials.password);
    await loginPage.expectError(errors.credentials);
  });
}

for (const credentials of missingCredentials) {
  test(`TC-LP03 | validates ${credentials.label}`, async ({ loginPage }) => {
    await loginPage.login(credentials.username, credentials.password);
    await loginPage.expectError(credentials.error);
  });
}

test('TC-LP04 | locked account cannot log in', async ({ loginPage }) => {
  await loginPage.login(accounts.locked.username, accounts.locked.password);
  await loginPage.expectError(errors.locked);
});

test('TC-LP09 | logout prevents direct inventory access', async ({ page, loginPage, shop }) => {
  await loginPage.login(accounts.standard.username, accounts.standard.password);
  await shop.expectInventory();
  const protectedURL = page.url();

  await test.step('Log out from the menu', async () => {
    await page.getByRole('button', { name: 'Open Menu', exact: true }).click();
    await page.getByTestId('logout-sidebar-link').click();
    await loginPage.expectSignedOut();
  });

  await test.step('Revisit the protected URL in the same browser context', async () => {
    await page.goto(protectedURL);
    await loginPage.expectSignedOut();
    await expect(page.getByTestId('error')).toContainText('You can only access');
  });
});
