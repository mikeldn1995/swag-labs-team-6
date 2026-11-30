import { test, expect } from './fixtures';
import { CheckoutPage } from '../pages/CheckoutPage';
import { accounts, checkoutBaseline, products } from '../test-data/swag-labs';

test('CMP-01 | shared two-product checkout journey', async ({ page, loginPage, shop }, testInfo) => {
  const checkout = new CheckoutPage(page);
  const basket = [products.backpack, products.bikeLight];

  await test.step('Log in, add both products and check the cart', async () => {
    await loginPage.open();
    await loginPage.login(accounts.standard.username, accounts.standard.password);
    await shop.expectInventory();
    await expect(shop.badge).toHaveCount(0);
    await shop.openCart();
    await expect(shop.items).toHaveCount(0);
    await expect(shop.badge).toHaveCount(0);
    await page.getByTestId('continue-shopping').click();
    await shop.expectInventory();
    await page.getByTestId('add-to-cart-sauce-labs-backpack').click();
    await expect(shop.badge).toHaveText('1');
    await page.getByTestId('add-to-cart-sauce-labs-bike-light').click();
    await expect(shop.badge).toHaveText('2');
    await shop.openCart();
    await checkout.expectBasket(basket);
  });

  await test.step('Enter Test Tester / 02600 and verify overview and totals', async () => {
    await checkout.enterCustomerInformation();
    await checkout.expectBasket(basket);
    await checkout.expectTotals(basket, checkoutBaseline.taxCents);
    await testInfo.attach('checkout-overview', { body: await page.screenshot(), contentType: 'image/png' });
  });

  await test.step('Finish the order and verify confirmation', async () => {
    await checkout.finish();
    await expect(shop.badge).toHaveCount(0);
    await testInfo.attach('order-confirmation', { body: await page.screenshot(), contentType: 'image/png' });
  });

  await test.step('Return home and prove the cart is empty', async () => {
    await page.getByTestId('back-to-products').click();
    await shop.expectInventory();
    await expect(shop.badge).toHaveCount(0);
    await shop.openCart();
    await expect(shop.items).toHaveCount(0);
    await expect(shop.badge).toHaveCount(0);
  });
});
