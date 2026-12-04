import { test, expect } from '@playwright/test';

test('test', async ({ page }) => {
  await page.goto('http://localhost:3000/login');
  await page.getByRole('textbox', { name: 'Email cím' }).click();
  await page.getByRole('textbox', { name: 'Email cím' }).fill('admin@admin.com');
  await page.getByRole('textbox', { name: 'Email cím' }).press('Tab');
  await page.getByRole('textbox', { name: 'Jelszó' }).fill('abcd1234');
  await page.getByRole('textbox', { name: 'Jelszó' }).press('Tab');
  await page.getByRole('button', { name: 'Belépés' }).click();
  await page.getByRole('button', { name: 'Skill kezelés ▼' }).click();
  await page.getByRole('link', { name: 'Skill időszakok' }).click();
  await page.getByRole('textbox', { name: 'Elnevezés (pl. 2026 H1)' }).click();
  await page.getByRole('textbox', { name: 'Elnevezés (pl. 2026 H1)' }).fill('2026-10');
  await page.getByRole('textbox', { name: 'Elnevezés (pl. 2026 H1)' }).press('Tab');
  await page.getByRole('textbox').nth(1).fill('2026-10-01');
  await page.getByRole('textbox').nth(2).fill('2026-12-31');
  page.once('dialog', dialog => {
    console.log(`Dialog message: ${dialog.message()}`);
    dialog.dismiss().catch(() => {});
  });
  await page.getByRole('button', { name: 'Időszak nyitása' }).click();
  await page.getByRole('button', { name: 'Kijelentkezés' }).click();
});