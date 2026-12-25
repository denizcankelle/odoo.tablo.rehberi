[Türkçe](../README.md)

# Odoo Table Guide

A reference for the tables of the Odoo Community database (PostgreSQL), organized by module. 856 tables and 7,111 fields with their types, descriptions, codes and relations. Based on Odoo 20.0; the differences from 18.0 and 19.0 are on a separate page.

> **Note:** The descriptions were prepared with the help of AI. This project is not official Odoo documentation and may contain errors. Tables vary by version and installed modules; check your own system before relying on them.

**[Search tables, fields or ready-made queries](https://denizcankelle.github.io/odoo.tablo.rehberi/en/)** (works on phones too)

## Modules

| Module | Tables |
|---|---|
| [Contacts, Companies and Users](modules/01-kisi-sirket-kullanici.md) | 26 |
| [Accounting and Invoicing](modules/02-muhasebe.md) | 36 |
| [Analytic Accounting](modules/03-analitik.md) | 6 |
| [Online Payments](modules/04-cevrimici-odeme.md) | 5 |
| [Sales](modules/05-satis.md) | 12 |
| [CRM and Campaigns](modules/06-crm.md) | 21 |
| [Purchasing](modules/07-satinalma.md) | 5 |
| [Products, Prices and Units](modules/08-urun.md) | 21 |
| [Inventory and Delivery](modules/09-stok.md) | 27 |
| [Manufacturing](modules/10-uretim.md) | 14 |
| [Repairs and Maintenance](modules/11-onarim-bakim.md) | 8 |
| [Fleet](modules/12-filo.md) | 11 |
| [Projects and Tasks](modules/13-proje.md) | 12 |
| [Employees and Working Schedules](modules/14-calisan.md) | 18 |
| [Time Off and Attendance](modules/15-izin-yoklama.md) | 10 |
| [Recruitment and Skills](modules/16-ise-alim-yetkinlik.md) | 16 |
| [Point of Sale (POS)](modules/17-satis-noktasi.md) | 20 |
| [Website and eCommerce](modules/18-web-magaza.md) | 19 |
| [Coupons and Loyalty](modules/19-sadakat.md) | 6 |
| [Calendar](modules/20-takvim.md) | 8 |
| [Messaging, Email and SMS](modules/21-mesajlasma.md) | 55 |
| [Event](modules/22-etkinlik.md) | 34 |
| [Surveys and Mass Mailing](modules/23-anket-bulten.md) | 16 |
| [System and Access Rights](modules/24-sistem.md) | 69 |
| [Many2many Relation Tables](modules/25-iliski-tablolari.md) | 328 |
| [Turkey e-Documents (18.0 and 19.0)](modules/26-turkiye-e-belge.md) | 4 |
| [Blog and Forum](modules/27-blog-forum.md) | 10 |
| [eLearning](modules/28-e-ogrenme.md) | 11 |
| [Live Chat](modules/29-canli-destek.md) | 8 |
| [Gamification](modules/30-oyunlastirma.md) | 8 |
| [Lunch Orders](modules/31-yemek.md) | 8 |
| [Spreadsheet Dashboards](modules/32-pano.md) | 4 |

328 of the tables are relation tables of many2many fields in Odoo; they hold only two numbers.

## Other pages

- [List of all tables](https://denizcankelle.github.io/odoo.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, basic concepts, code lists and Enterprise topics](guide/tables.md)
- [Reports](reports/README.md): aging, customer and vendor balances, trial balance, stock, open orders, monthly sales, manufacturing, POS, time off, expiration dates, subcontractor stock, timesheets, email results, profitability, inventory turnover, purchasing performance, VAT check
- How to: [Odoo: which table holds the stock quantity?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/odoo-stok-miktari.html)
- [Version differences: 18.0, 19.0 and 20.0](guide/version-differences.md)
- [Turkey-specific information](guide/turkey.md): e-invoice and e-delivery note columns, tax office, VAT withholding
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/odoo.html))
- [Common mistakes](guide/common-mistakes.md): variants, UTC times, jsonb fields, signs, exchange rates
- [Checking against your own system](../dogrulama/README.md) (Turkish)
- [Version and changes](CHANGELOG.md)

Search across all programs and table equivalents: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **Model and table name:** the Odoo model `sale.order` is the table `sale_order`. Exceptions are noted on the table.
- **System fields:** tables also have `id` (primary key), `create_uid` (user who created the record), `create_date` (creation time), `write_uid` (last changed by) and `write_date` (time of the last change). They are not repeated for each table. Relation tables do not have them.
- **Square brackets:** a `[translatable]` column is `jsonb` with a value per language; a `[per company]` column is `jsonb` with a value per company. If it says `[... module]`, the column exists only when that module is installed. How to read them is explained on the [quick start page](guide/tables.md#translatable-fields).
- **Real columns only:** computed fields that appear on Odoo screens but are not stored in the database are not here. File and image fields are in `ir_attachment`.
- **Columns without a description:** 21 display-related columns are listed by name only on the Turkish module pages.
- **Not included:** all Community apps are here. Only these are missing: localization modules for other countries, columns added by foreign payment providers and payment terminals (except iyzico, a Turkish provider), Peppol settings columns, template tables of website themes, test and sample data tables, temporary wizard tables.
- **Type:** the PostgreSQL type. Decimal numbers are mostly `numeric` with unlimited precision; Odoo does the rounding itself.
- **Enterprise:** tables of the Enterprise modules are not here, because their source code is not public.
- **Add-ons and your own fields:** fields added with Odoo Studio or manually start with `x_`.
- The sample queries are for PostgreSQL and only read data.

## How it was prepared

Odoo's Python model files were analyzed without being executed; the fields that modules add to each other were merged according to Odoo's own rules. All table names, column names, types, required flags, code values and relations come from this source. The field names were also compared with the field list in Odoo's translation templates: 98.4 percent were found there too, and most of the rest are fields that the source excludes from translation. No comparison was made with an installed Odoo database; you can use the [checking tool](../dogrulama/README.md) for that.

The reports were run on PostgreSQL 16 and DuckDB with made-up data, and the results were compared with values worked out by hand. The English descriptions were translated from the Turkish ones in this guide.

## Sources

- [odoo/odoo](https://github.com/odoo/odoo), Community edition, branches 20.0, 19.0 and 18.0, GNU LGPL v3: table and column names, types, codes, relations

Only these facts were taken. The descriptions and queries were written for this guide; no code, help text or description was copied from the source.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/odoo.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details, and do not copy text from the Odoo documentation or source code. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Notices are in the [NOTICE](../NOTICE) file.

Odoo is a trademark of Odoo S.A. This project is not affiliated with Odoo S.A.
