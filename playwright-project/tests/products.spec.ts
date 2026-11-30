import { test, expect } from './fixtures';
import { accounts, products, sortOptions } from '../test-data/swag-labs';

test.beforeEach(async ({ loginPage, shop }) => {
  await loginPage.open();
  await loginPage.login(accounts.standard.username, accounts.standard.password);
  await shop.expectInventory();
  await expect(shop.badge).toHaveCount(0);
});

test('TC-LP05 | inventory information matches both product detail pages', async ({ shop }) => {
  for (const product of [products.backpack, products.bikeLight]) {
    await test.step(`Check ${product.name} card and name link`, async () => {
      await shop.expectProductCard(product);
      await shop.openProduct(product);
      await shop.expectProductDetails(product);
      await shop.backToProducts();
    });
  }
});

test('TC-LP06 | add and remove Backpack on its detail page', async ({ page, shop }) => {
  await shop.openProduct(products.backpack);
  await shop.expectProductDetails(products.backpack);

  await test.step('Add from details and verify one cart item', async () => {
    await page.getByRole('button', { name: 'Add to cart', exact: true }).click();
    await expect(shop.badge).toHaveText('1');
    await expect(page.getByRole('button', { name: 'Remove', exact: true })).toBeVisible();
    await shop.openCart();
    await shop.expectSingleCartItem(products.backpack);
  });

  await test.step('Remove on details and verify the empty cart', async () => {
    await shop.openProduct(products.backpack);
    await page.getByRole('button', { name: 'Remove', exact: true }).click();
    await expect(page.getByRole('button', { name: 'Add to cart', exact: true })).toBeVisible();
    await expect(shop.badge).toHaveCount(0);
    await shop.backToProducts();
    await shop.openCart();
    await expect(shop.items).toHaveCount(0);
    await expect(shop.badge).toHaveCount(0);
  });
});

test('TC-LP07 | all four sort options preserve the complete inventory', async ({ shop }) => {
  const original = await shop.readInventory();
  const originalNames = original.map(item => item.name);
  expect(new Set(originalNames).size).toBe(original.length);
  const namesAZ = [...originalNames].sort((a, b) => a.localeCompare(b, 'en'));
  const pricesAscending = original.map(item => item.price).sort((a, b) => a - b);
  const byName = (a: { name: string }, b: { name: string }) => a.name.localeCompare(b.name, 'en');

  for (const option of sortOptions) {
    await test.step(option.label, async () => {
      await shop.sort.selectOption(option.value);
      await expect(shop.sort).toHaveValue(option.value);
      const expected = option.field === 'name' ? [...namesAZ] : [...pricesAscending];
      if (option.descending) expected.reverse();

      if (option.field === 'name') {
        await expect(shop.names).toHaveText(expected as string[]);
      } else {
        await expect(shop.prices).toHaveText((expected as number[]).map(price => `$${price.toFixed(2)}`));
      }
      // Compare name/price pairs as a set as well as checking full sort order.
      // Equal-price ties are deliberately allowed in either order.
      const actual = await shop.readInventory();
      expect([...actual].sort(byName)).toEqual([...original].sort(byName));
      expect(new Set(actual.map(item => item.name)).size).toBe(original.length);
    });
  }
});

test('TC-LP08 | All Items and closing the menu retain cart state', async ({ page, shop }) => {
  await shop.openProduct(products.backpack);
  await page.getByRole('button', { name: 'Add to cart', exact: true }).click();
  await expect(shop.badge).toHaveText('1');

  await test.step('All Items returns from details to inventory', async () => {
    await page.getByRole('button', { name: 'Open Menu', exact: true }).click();
    await page.getByTestId('inventory-sidebar-link').click();
    await shop.expectInventory();
    await expect(shop.badge).toHaveText('1');
  });

  await test.step('Close the menu without navigating', async () => {
    const inventoryURL = page.url();
    await page.getByRole('button', { name: 'Open Menu', exact: true }).click();
    await expect(page.getByTestId('inventory-sidebar-link')).toBeVisible();
    await page.getByRole('button', { name: 'Close Menu', exact: true }).click();
    await expect(page.getByTestId('inventory-sidebar-link')).toBeHidden();
    await expect(page.getByRole('button', { name: 'Close Menu', exact: true })).toBeHidden();
    await expect(page).toHaveURL(inventoryURL);
    await expect(shop.badge).toHaveText('1');
  });

  await shop.openCart();
  await shop.expectSingleCartItem(products.backpack);
});
