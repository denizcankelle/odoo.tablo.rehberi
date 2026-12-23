# Table Relations

[← Home](../README.md) · [Türkçe](../../odoo/iliski-semasi.md)

Odoo creates foreign keys in PostgreSQL for most Many2one fields. There are no foreign keys for company-dependent fields stored in `jsonb` or for generic links such as `res_id`.

## Sales

```mermaid
erDiagram
    res_partner ||--o{ sale_order : "partner_id"
    crm_lead ||--o{ sale_order : "opportunity_id"
    sale_order ||--o{ sale_order_line : "order_id"
    product_product ||--o{ sale_order_line : "product_id"
    sale_order ||--o{ stock_picking : "sale_id"
    sale_order_line ||--o{ stock_move : "sale_line_id"
    sale_order_line ||--o{ sale_order_line_invoice_rel : "order_line_id"
    account_move_line ||--o{ sale_order_line_invoice_rel : "invoice_line_id"
    account_move ||--o{ account_move_line : "move_id"
```

## Purchasing

```mermaid
erDiagram
    res_partner ||--o{ purchase_order : "partner_id"
    purchase_requisition ||--o{ purchase_order : "requisition_id"
    purchase_order ||--o{ purchase_order_line : "order_id"
    product_product ||--o{ purchase_order_line : "product_id"
    purchase_order_line ||--o{ stock_move : "purchase_line_id"
    purchase_order_line ||--o{ account_move_line : "purchase_line_id"
```

## Accounting

```mermaid
erDiagram
    account_journal ||--o{ account_move : "journal_id"
    account_move ||--o{ account_move_line : "move_id"
    account_account ||--o{ account_move_line : "account_id"
    res_partner ||--o{ account_move_line : "partner_id"
    account_move_line ||--o{ account_partial_reconcile : "debit_move_id"
    account_move_line ||--o{ account_partial_reconcile : "credit_move_id"
    account_full_reconcile ||--o{ account_move_line : "full_reconcile_id"
    account_payment }o--o| account_move : "move_id"
    account_bank_statement_line ||--|| account_move : "move_id"
    account_tax ||--o{ account_move_line : "tax_line_id"
```

## Products and inventory

```mermaid
erDiagram
    product_category ||--o{ product_template : "categ_id"
    product_template ||--o{ product_product : "product_tmpl_id"
    uom_uom ||--o{ product_template : "uom_id"
    product_product ||--o{ stock_quant : "product_id"
    stock_location ||--o{ stock_quant : "location_id"
    stock_lot ||--o{ stock_quant : "lot_id"
    stock_warehouse ||--o{ stock_location : "warehouse_id"
    stock_picking_type ||--o{ stock_picking : "picking_type_id"
    stock_picking ||--o{ stock_move : "picking_id"
    stock_move ||--o{ stock_move_line : "move_id"
    stock_lot ||--o{ stock_move_line : "lot_id"
```

## Manufacturing

```mermaid
erDiagram
    product_template ||--o{ mrp_bom : "product_tmpl_id"
    mrp_bom ||--o{ mrp_bom_line : "bom_id"
    mrp_bom ||--o{ mrp_routing_workcenter : "bom_id"
    mrp_bom ||--o{ mrp_production : "bom_id"
    mrp_production ||--o{ mrp_workorder : "production_id"
    mrp_workcenter ||--o{ mrp_workorder : "workcenter_id"
    mrp_production ||--o{ stock_move : "raw_material_production_id"
    mrp_production ||--o{ stock_move : "production_id"
```

## Employees, time off and projects

```mermaid
erDiagram
    hr_employee ||--o{ hr_version : "employee_id"
    hr_department ||--o{ hr_version : "department_id"
    hr_job ||--o{ hr_version : "job_id"
    hr_employee ||--o{ hr_leave : "employee_id"
    hr_employee ||--o{ hr_leave_allocation : "employee_id"
    hr_work_entry_type ||--o{ hr_leave : "work_entry_type_id"
    hr_employee ||--o{ hr_attendance : "employee_id"
    project_project ||--o{ project_task : "project_id"
    project_task ||--o{ project_task_user_rel : "task_id"
    project_task ||--o{ account_analytic_line : "task_id"
    hr_employee ||--o{ account_analytic_line : "employee_id"
```

## Point of sale

```mermaid
erDiagram
    pos_config ||--o{ pos_session : "config_id"
    pos_session ||--o{ pos_order : "session_id"
    pos_order ||--o{ pos_order_line : "order_id"
    pos_order ||--o{ pos_payment : "pos_order_id"
    pos_payment_method ||--o{ pos_payment : "payment_method_id"
    pos_session ||--o{ account_move : "pos_session_sales_id"
```

## Marketing

```mermaid
erDiagram
    utm_campaign ||--o{ mailing_mailing : "campaign_id"
    mailing_list ||--o{ mailing_subscription : "list_id"
    mailing_contact ||--o{ mailing_subscription : "contact_id"
    mailing_mailing ||--o{ mailing_trace : "mass_mailing_id"
    mailing_mailing ||--o{ link_tracker : "mass_mailing_id"
    link_tracker ||--o{ link_tracker_click : "link_id"
```

## Events

```mermaid
erDiagram
    event_event ||--o{ event_event_ticket : "event_id"
    event_event ||--o{ event_registration : "event_id"
    event_event_ticket ||--o{ event_registration : "event_ticket_id"
    event_event ||--o{ event_track : "event_id"
    event_track ||--o{ event_track_visitor : "track_id"
    event_event ||--o{ event_booth : "event_id"
    sale_order ||--o{ event_registration : "sale_order_id"
```

## Courses, forum and live chat

```mermaid
erDiagram
    slide_channel ||--o{ slide_slide : "channel_id"
    slide_channel ||--o{ slide_channel_partner : "channel_id"
    slide_slide ||--o{ slide_slide_partner : "slide_id"
    slide_slide ||--o{ slide_question : "slide_id"
    slide_question ||--o{ slide_answer : "question_id"
    forum_forum ||--o{ forum_post : "forum_id"
    forum_post ||--o{ forum_post_vote : "post_id"
    im_livechat_channel ||--o{ discuss_channel : "livechat_channel_id"
    discuss_channel ||--o{ im_livechat_channel_member_history : "channel_id"
    chatbot_script ||--o{ chatbot_script_step : "chatbot_script_id"
```
