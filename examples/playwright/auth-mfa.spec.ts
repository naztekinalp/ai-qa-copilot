import { test, expect } from '@playwright/test';

test.describe('Auth MFA', () => {
  test('user can complete login with valid MFA code', async ({ page }) => {
    await page.goto('/login');
    await page.fill('[data-testid=email]', 'user@example.com');
    await page.fill('[data-testid=password]', 'password123');
    await page.click('[data-testid=login]');

    await expect(page.locator('[data-testid=mfa-input]')).toBeVisible();
    await page.fill('[data-testid=mfa-input]', '123456');
    await page.click('[data-testid=verify]');

    await expect(page).toHaveURL('/dashboard');
  });

  test('shows error on invalid MFA code', async ({ page }) => {
    await page.goto('/login');
    // ... login steps
    await page.fill('[data-testid=mfa-input]', '000000');
    await page.click('[data-testid=verify]');

    await expect(page.locator('[data-testid=error]')).toContainText('Invalid code');
  });
});
