import { test, expect } from '@playwright/test';

test.describe('Checkout Promo Codes', () => {
  test('applies valid promo code correctly', async ({ page }) => {
    await page.goto('/checkout');
    await page.fill('[data-testid=promo]', 'SAVE20');
    await page.click('[data-testid=apply-promo]');

    await expect(page.locator('[data-testid=discount]')).toContainText('20%');
    await expect(page.locator('[data-testid=total]')).toContainText('80.00');
  });

  test('does not allow stacking incompatible promos', async ({ page }) => {
    await page.goto('/checkout');
    await page.fill('[data-testid=promo]', 'SAVE20');
    await page.click('[data-testid=apply-promo]');
    await page.fill('[data-testid=promo]', 'FREESHIP');
    await page.click('[data-testid=apply-promo]');

    await expect(page.locator('[data-testid=error]')).toBeVisible();
  });
});
