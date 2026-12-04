import { test, expect } from '@playwright/test';

test('test', async ({ page }) => {
  await page.goto('http://localhost:3000/login');
  await page.getByRole('textbox', { name: 'Email cím' }).click();
  await page.getByRole('textbox', { name: 'Email cím' }).fill('admin@admin.com');
  await page.getByRole('textbox', { name: 'Jelszó' }).click();
  await page.getByRole('textbox', { name: 'Jelszó' }).fill('abcd1234');
  await page.getByRole('button', { name: 'Belépés' }).click();
  await page.getByRole('button', { name: 'Choose File' }).setInputFiles('1794161208670-dolgozok_listaja.xlsx');
  page.once('dialog', dialog => {
    console.log(`Dialog message: ${dialog.message()}`);
    dialog.dismiss().catch(() => {});
  });
  await page.getByRole('button', { name: 'Feltöltés' }).click();
  await page.getByRole('button', { name: 'Kijelentkezés' }).click();
});