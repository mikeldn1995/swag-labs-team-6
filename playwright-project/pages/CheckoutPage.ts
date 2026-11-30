import { expect, type Page } from '@playwright/test';
import { checkoutCustomer, type Product } from '../test-data/swag-labs';

export class CheckoutPage {
  constructor(readonly page: Page) {}

  async expectBasket(products: Product[]) {
    await expect(this.page.getByTestId('inventory-item')).toHaveCount(products.length);
    for (const product of products) {
      const row = this.page.getByTestId('inventory-item').filter({
        has: this.page.getByTestId(`item-${product.id}-title-link`),
      });
      await expect(row).toHaveCount(1);
      await expect(row.getByTestId('inventory-item-name')).toBeVisible();
      await expect(row.getByTestId('inventory-item-name')).toHaveText(product.name);
      await expect(row.getByTestId('inventory-item-price')).toBeVisible();
      await expect(row.getByTestId('inventory-item-price')).toHaveText(product.price);
      await expect(row.getByTestId('item-quantity')).toBeVisible();
      await expect(row.getByTestId('item-quantity')).toHaveText('1');
    }
  }

  async enterCustomerInformation() {
    await this.page.getByTestId('checkout').click();
    await expect(this.page).toHaveURL(/\/checkout-step-one\.html$/);
    await expect(this.page.getByTestId('title')).toHaveText('Checkout: Your Information');
    await this.page.getByTestId('firstName').fill(checkoutCustomer.firstName);
    await this.page.getByTestId('lastName').fill(checkoutCustomer.lastName);
    await this.page.getByTestId('postalCode').fill(checkoutCustomer.postalCode);
    await this.page.getByTestId('continue').click();
    await expect(this.page).toHaveURL(/\/checkout-step-two\.html$/);
    await expect(this.page.getByTestId('title')).toHaveText('Checkout: Overview');
    await expect(this.page.getByTestId('error')).toHaveCount(0);
  }

  async expectTotals(products: Product[], expectedTaxCents: number) {
    const subtotalCents = products.reduce((sum, product) =>
      sum + Math.round(Number(product.price.slice(1)) * 100), 0);
    const money = (cents: number) => `$${(cents / 100).toFixed(2)}`;
    await expect(this.page.getByTestId('subtotal-label')).toHaveText(`Item total: ${money(subtotalCents)}`);
    await expect(this.page.getByTestId('tax-label')).toHaveText(`Tax: ${money(expectedTaxCents)}`);
    await expect(this.page.getByTestId('total-label')).toHaveText(`Total: ${money(subtotalCents + expectedTaxCents)}`);
  }

  async finish() {
    await this.page.getByTestId('finish').click();
    await expect(this.page).toHaveURL(/\/checkout-complete\.html$/);
    await expect(this.page.getByTestId('title')).toHaveText('Checkout: Complete!');
    await expect(this.page.getByTestId('complete-header')).toHaveText('Thank you for your order!');
  }
}
