# Common Mistakes

[← Home](../README.md) · [Türkçe](../../odoo/sik-yapilan-hatalar.md)

## 1. Adding up draft and cancelled documents

Draft invoices are in `account_move` too. In accounting reports, add the condition `state = 'posted'`, or `parent_state = 'posted'` if you start from the lines.

## 2. Not filtering by company

Records of all companies in the database are kept together. Filter document tables on `company_id`. Shared master records can have an empty `company_id`, so write `company_id = 1 OR company_id IS NULL` for them.

## 3. Joining `product_id` to the product template

`product_id` on lines is a `product_product.id` value. If you join it directly to `product_template.id` you get no error, but you do get the name of the wrong product.

```sql
SELECT l.id, u.default_code, t.name ->> 'en_US' AS product
FROM sale_order_line l
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id;
```

## 4. Treating a `jsonb` field as plain text

`WHERE name = 'Table'` does not work on a translatable field. Pick the language: `name ->> 'en_US'`. If you want another language, fall back to English for records without a translation: `COALESCE(name ->> 'tr_TR', name ->> 'en_US')`. In company-dependent fields the key is the company number: `standard_price ->> '1'`.

## 5. Not converting times

`timestamp` columns are in UTC. In Turkey (UTC+3), transactions between 00:00 and 03:00 fall on the previous day if they are not converted. In daily and monthly reports, convert before grouping:

```sql
SELECT CAST(date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS day, COUNT(*)
FROM sale_order
GROUP BY 1;
```

A single `AT TIME ZONE 'Europe/Istanbul'` converts in the wrong direction. Use your own time zone name.

## 6. Counting section and note lines

In `sale_order_line` and `purchase_order_line`, section headings and notes are rows too. Add the condition `display_type IS NULL`. `account_move_line` is different: there, product lines have the value `product`, and empty rows are manually entered journal items.

## 7. Adding up all invoice lines

The `account_move_line` rows of any document add up to zero, because product, tax and receivable/payable lines are kept together. For revenue take the rows with `display_type = 'product'`; for customer or vendor amounts take the rows whose account type is `asset_receivable` or `liability_payable`.

## 8. Mixing up signs

`balance` is positive for debits and negative for credits, which is why sales revenue looks negative. `amount_total` and `amount_residual` are unsigned and are positive on credit notes too. To deduct credit notes, use `amount_total_signed`: it is negative on customer credit notes. It is also negative on vendor bills.

## 9. Adding up different currencies

`account_move.amount_total` and `sale_order.amount_total` are in the document currency. For the company currency, use `amount_total_signed` on invoices and `balance` on lines. On orders, divide by `currency_rate`: `amount_total / currency_rate`.

## 10. Reading the exchange rate the wrong way round

`res_currency_rate.rate` is the value of one unit of the company currency in the foreign currency. For a company working in Turkish lira with a dollar rate of 40, `rate` is 0.025. A rate may not have been entered every day; take the last row before the date:

```sql
SELECT 1 / k.rate AS exchange_rate
FROM res_currency_rate k
JOIN res_currency c ON c.id = k.currency_id
WHERE c.name = 'USD' AND k.name <= DATE '2026-06-30' AND (k.company_id = 1 OR k.company_id IS NULL)
ORDER BY k.name DESC, k.company_id NULLS LAST
LIMIT 1;
```

Rates are stored under the root company; if you work in a branch, use the number of the parent company.

## 11. Computing stock from moves

`stock_quant` is enough for current stock. If you compute it from moves (for a past date), add the condition `state = 'done'`, check the `usage` of the locations and use `quantity_product_uom`; `quantity` is in the move's own unit. `quantity_product_uom` is new in 20.0; in earlier versions you have to convert units yourself.

## 12. Forgetting archived records

Records with `active = false` are hidden on screen but are still used on old documents. Do not filter on the `active` field of master records in document reports; do so when you want a current list. Lost opportunities are archived too.

## 13. Looking for the account code in a `code` column

Since 18.0, `account_account` has no `code` column. The code is stored in `code_store` under the root company's number: `code_store ->> '1'`. The companies of an account are in [`account_account_res_company_rel`](../modules/25-iliski-tablolari.md#account_account_res_company_rel); there is no `company_id` column.

## 14. Joining the header amount to the lines and adding it up

`sale_order.amount_total` is the order total. When joined to the lines it is repeated once per line. Take the total from `price_subtotal` on the lines.

## 15. Rows multiplying in many2many relations

Joining relation tables such as taxes, tags or categories multiplies the row by the number of linked records. Add up the amounts first, or reduce them to a single row with `string_agg`.

```sql
SELECT s.name, s.amount_total,
       (SELECT string_agg(e.name ->> 'en_US', ', ')
        FROM sale_order_tag_rel x JOIN crm_tag e ON e.id = x.tag_id
        WHERE x.order_id = s.id) AS tags
FROM sale_order s;
```

## 16. Assuming the number is unique

The invoice number (`account_move.name`) is empty on drafts and can be the same in different companies. Always link records by `id`.

## 17. Counting course sections, forum answers or survey tests

Some tables hold different kinds of rows:

- `slide_slide`: a row with `is_category = true` is a section heading, not course content.
- `forum_post`: if `parent_id` is set, it is an answer, not a question.
- `survey_question`: a row with `is_page = true` is a section, not a question.
- `survey_user_input`: a row with `test_entry = true` is a test.
- `mailing_trace`: a row with `is_test_trace = true` is a test mailing.
- `account_analytic_line`: if `project_id` is empty, it is an accounting record, not a timesheet.

## 18. Writing directly to the tables

Do not change Odoo tables with `INSERT`, `UPDATE` or `DELETE`. Stored computed fields, the stock balance and the accounting chain are not updated, and the data gets corrupted. To create records, use the import screen, the API or server actions. For reports, create a separate PostgreSQL user with read-only rights.

## 19. Exporting secrets

The tables `res_users`, `ir_mail_server`, `fetchmail_server`, `payment_provider`, `ir_config_parameter`, `res_users_settings`, `res_users_apikeys`, `res_company_ldap`, `iap_account` and `certificate_key` contain password hashes, passwords or keys. In reports, list the columns you need instead of `SELECT *`.
