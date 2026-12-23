import { expect, test as setup } from '@playwright/test';

// The user the app's own UserSeeder makes, for a throwaway database only.
setup('log in', async ({ page }) => {
  await page.goto('/login');
  await page.locator('input[name="email"]').fill('test@example.com');
  await page.locator('input[name="password"]').fill('password');
  await page.getByRole('button', { name: 'Login' }).click();
  await expect(page).not.toHaveURL(/\/login/);
});
