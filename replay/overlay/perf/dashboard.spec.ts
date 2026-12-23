import { expect, test } from '@playwright/test';

test('dashboard', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/');
    await expect(page.getByText('My first project').filter({ visible: true }).first()).toBeVisible();
  });
});
