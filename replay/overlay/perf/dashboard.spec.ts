import { expect, test } from '@playwright/test';

test('dashboard', async ({ page }) => {
  await page.goto('/');
  await expect(page.getByText('My first project').first()).toBeVisible();
});
