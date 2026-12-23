import { expect, test } from '@playwright/test';

test('application', async ({ page }) => {
  await page.goto('/project/project/environment/pairrun-environment/application/nodejs');
  await expect(page.getByText('Node.js Fastify Example').first()).toBeVisible();
});
