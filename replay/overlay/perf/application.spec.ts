import { expect, test } from '@playwright/test';

test('application', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/project/project/environment/pairrun-environment/application/nodejs');
    await expect(page.getByText('Node.js Fastify Example').first()).toBeVisible();
  });
});
