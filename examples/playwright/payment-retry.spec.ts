import { test, expect } from '@playwright/test';

test.describe('Payment Retry', () => {
  test('should not double-charge on concurrent retries', async ({ page }) => {
    await page.goto('/checkout');
    await page.fill('[data-testid=card-number]', '4242424242424242');
    await page.click('[data-testid=pay]');

    // Trigger two parallel retries
    await Promise.all([
      page.click('[data-testid=retry]'),
      page.click('[data-testid=retry]'),
    ]);

    await expect(page.locator('[data-testid=charge-count]')).toHaveText('1');
    await expect(page.locator('[data-testid=status]')).toContainText('Paid');
  });

  test('should recover from partial failure', async ({ page }) => {
    await page.goto('/checkout');
    await page.fill('[data-testid=card-number]', '4242424242424242');

    // Simulate network failure on first attempt
    await page.route('**/api/charge', route => route.abort());
    await page.click('[data-testid=pay]');
    await expect(page.locator('[data-testid=error]')).toBeVisible();

    // Clear the failure and retry successfully
    await page.unroute('**/api/charge');
    await page.click('[data-testid=retry]');

    await expect(page.locator('[data-testid=status]')).toContainText('Paid');
    await expect(page.locator('[data-testid=charge-count]')).toHaveText('1');
  });
});
