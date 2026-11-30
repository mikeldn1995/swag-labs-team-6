import { expect, type Page } from '@playwright/test';

export class LoginPage {
  constructor(readonly page: Page) {}

  async open() {
    await this.page.goto('/');
    await this.expectSignedOut();
  }

  async login(username: string, password: string) {
    await this.page.getByPlaceholder('Username', { exact: true }).fill(username);
    await this.page.getByPlaceholder('Password', { exact: true }).fill(password);
    await this.page.getByRole('button', { name: 'Login', exact: true }).click();
  }

  async expectSignedOut() {
    await expect(this.page).toHaveURL('https://www.saucedemo.com/');
    await expect(this.page.getByPlaceholder('Username', { exact: true })).toBeVisible();
    await expect(this.page.getByPlaceholder('Password', { exact: true })).toBeVisible();
    await expect(this.page.getByRole('button', { name: 'Login', exact: true })).toBeVisible();
    await expect(this.page.getByTestId('inventory-list')).toHaveCount(0);
    await expect(this.page.getByTestId('shopping-cart-link')).toHaveCount(0);
  }

  async expectError(message: string) {
    await this.expectSignedOut();
    await expect(this.page.getByTestId('error')).toBeVisible();
    await expect(this.page.getByTestId('error')).toHaveText(message);
  }
}
