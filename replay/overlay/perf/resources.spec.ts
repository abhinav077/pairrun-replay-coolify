import { expect, test } from '@playwright/test';

test('resources', async ({ page }) => {
  await page.goto('/project/project/environment/pairrun-environment');
  await expect(page.getByText('AdonisJS Example').first()).toBeVisible();
});
