import { expect, type Locator, type Page } from '@playwright/test';
import type { Product } from '../test-data/swag-labs';

export type InventoryEntry = { name: string; price: number };

export class ShopPage {
  constructor(readonly page: Page) {}

  get items() { return this.page.getByTestId('inventory-item'); }
  get badge() { return this.page.getByTestId('shopping-cart-badge'); }
  get names() { return this.page.getByTestId('inventory-item-name'); }
  get prices() { return this.page.getByTestId('inventory-item-price'); }
  get sort() { return this.page.getByTestId('product-sort-container'); }

  async expectInventory() {
    await expect(this.page).toHaveURL(/\/inventory\.html$/);
    await expect(this.page.getByTestId('title')).toHaveText('Products');
    await expect(this.page.getByTestId('inventory-list')).toBeVisible();
    await expect(this.items.first()).toBeVisible();
  }

  async expectImageLoaded(image: Locator) {
    await expect(image).toBeVisible();
    await expect.poll(() => image.evaluate((element: HTMLImageElement) =>
      element.complete && element.naturalWidth > 0,
    ), { message: 'Product image should load successfully' }).toBe(true);
  }

  async expectProductCard(product: Product) {
    const card = this.items.filter({
      has: this.page.getByTestId('inventory-item-name').filter({ hasText: product.name }),
    });
    await expect(card).toHaveCount(1);
    await expect(card.getByTestId('inventory-item-name')).toBeVisible();
    await expect(card.getByTestId('inventory-item-name')).toHaveText(product.name);
    await expect(card.getByTestId('inventory-item-price')).toBeVisible();
    await expect(card.getByTestId('inventory-item-price')).toHaveText(product.price);
    await this.expectImageLoaded(card.getByRole('img', { name: product.name, exact: true }));
  }

  async openProduct(product: Product) {
    // Explicitly select the name link, not the separate image link.
    await this.page.getByTestId(`item-${product.id}-title-link`).click();
    await expect(this.page).toHaveURL(new RegExp(`/inventory-item\\.html\\?id=${product.id}$`));
    // The SPA changes the URL before it replaces the inventory DOM.
    await expect(this.page.getByRole('button', { name: 'Back to products', exact: true })).toBeVisible();
    await expect(this.items).toHaveCount(1);
  }

  async expectProductDetails(product: Product) {
    await expect(this.names).toBeVisible();
    await expect(this.names).toHaveText(product.name);
    await expect(this.prices).toBeVisible();
    await expect(this.prices).toHaveText(product.price);
    await expect(this.page.getByTestId('inventory-item-desc')).toBeVisible();
    await expect(this.page.getByTestId('inventory-item-desc')).toHaveText(product.description);
    await this.expectImageLoaded(this.page.getByRole('img', { name: product.name, exact: true }));
  }

  async backToProducts() {
    await this.page.getByRole('button', { name: 'Back to products', exact: true }).click();
    await this.expectInventory();
  }

  async openCart() {
    await this.page.getByTestId('shopping-cart-link').click();
    await expect(this.page).toHaveURL(/\/cart\.html$/);
    await expect(this.page.getByTestId('title')).toHaveText('Your Cart');
  }

  async expectSingleCartItem(product: Product) {
    await expect(this.items).toHaveCount(1);
    await expect(this.names).toHaveText(product.name);
    await expect(this.prices).toHaveText(product.price);
    await expect(this.page.getByTestId('item-quantity')).toHaveText('1');
    await expect(this.badge).toHaveText('1');
  }

  async readInventory(): Promise<InventoryEntry[]> {
    const names = await this.names.allTextContents();
    const prices = await this.prices.allTextContents();
    expect(names.length).toBeGreaterThan(1);
    expect(prices).toHaveLength(names.length);
    return names.map((name, index) => {
      const text = prices[index].trim();
      expect(text).toMatch(/^\$\d+\.\d{2}$/);
      return { name: name.trim(), price: Number(text.slice(1)) };
    });
  }
}
