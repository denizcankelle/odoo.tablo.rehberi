# Reports

[← Home](../README.md) · [Türkçe](../../odoo/raporlar/README.md)

| Report | What it shows |
|---|---|
| [Customer aging](01-musteri-yaslandirma.sql) | Open receivables by due date: 30/60/90 days |
| [Unpaid vendor bills](02-acik-alis-faturalari.sql) | Bills payable to vendors, due dates and delays |
| [Customer and vendor balances](03-cari-bakiye.sql) | Balances of customers and vendors as of the selected date |
| [Trial balance](04-mizan.sql) | Opening balance, debit, credit and balance by account |
| [Stock status](05-stok-durumu.sql) | On hand, reserved and available quantity and value by warehouse and location |
| [Open sales orders](06-acik-satis-siparisleri.sql) | Undelivered order quantity and amount |
| [Open purchase orders](07-acik-satinalma-siparisleri.sql) | Order quantity not yet received, and delays |
| [Monthly sales](08-aylik-satis.sql) | Sales, credit notes and net sales by month |
| [Best-selling products](09-en-cok-satan-urunler.sql) | Quantity and amount after credit notes |
| [Idle stock](10-hareketsiz-stok.sql) | Products with no outgoing move for a long time |
| [Manufacturing orders](11-uretim-emirleri.sql) | Open manufacturing orders, completed quantity and delays |
| [Invoice and payment matching](12-fatura-tahsilat.sql) | Which payment or credit note settled which invoice |
| [Daily POS takings](13-kasa-gunluk.sql) | Daily totals by point of sale and payment method |
| [Time off balance](14-izin-bakiyesi.sql) | Time off granted, used and remaining for employees |
| [Expiration dates](15-son-kullanma.sql) | Lots that have expired or are about to expire, and their locations |
| [Materials at subcontractors](16-fasoncu-stoku.sql) | Stock held in subcontractor locations |
| [Timesheets](17-zaman-cizelgesi.sql) | Time spent and cost by project and employee |
| [Mass email results](18-eposta-sonuclari.sql) | Emails delivered, opened, clicked and bounced |
| [Course attendance](19-kurs-katilimi.sql) | Enrollment and completion by course in eLearning |
| [Live chat](20-canli-destek.sql) | Sessions, response time and satisfaction by agent |
| [Lunch balance](21-yemek-bakiyesi.sql) | Remaining amount in employees' lunch accounts |
| [Item profitability](22-urun-karliligi.sql) | Net sales, cost, profit and margin by item |
| [Inventory turnover](23-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](24-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](25-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |

## Before you run them

- The queries are written for **PostgreSQL** and use the column names of Odoo 20.0. For names that changed since 18.0 and 19.0, see [version differences](../guide/version-differences.md).
- Change the company number and dates in the `p` section at the top of each query. Company numbers: `SELECT id, name FROM res_company`.
- Product, account and similar names are read in Turkish (`tr_TR`) if available and otherwise in English (`en_US`). Replace `tr_TR` with your own language code.
- Timestamps are stored in UTC and converted to `Europe/Istanbul`. Replace it with your own time zone.
- The queries do not apply Odoo's access rules; whoever connects sees all records. Use a PostgreSQL user with read-only rights.
- You cannot connect directly to the database on Odoo Online. You can take a backup and open it on your own computer.
- On large databases, try a short date range first.
- The queries only read data.
- The queries were tested not on a real Odoo database but on PostgreSQL 16 and DuckDB, with the table structure extracted from the 20.0 source code and made-up data. Compare the results with Odoo's own screens before relying on them: Accounting reports, Stock report, Sales analysis, Time Off overview.
