# Advanced Banking System — Teller Web (Flutter)

This repository contains the **Teller Web Portal** for the Advanced Banking System, built with **Flutter Web**.

The Teller portal focuses on daily branch operations: cash handling, customer lookup, transfers, reports, and auditing. The project demonstrates applying **software design patterns** in real banking workflows.

---

## Architecture (Feature-Based)

Each feature follows this structure:

- `data/` → data models + remote/local datasources + repository implementations  
- `logic/` → state management + business logic + design pattern code  
- `presentation/` → UI screens and reusable widgets

---

## Teller Features Overview

### 1) `teller_auth` — **Strategy Pattern**
**Purpose:** Teller login + load user role (Customer / Teller / Manager / Admin).  
**Why Strategy?** Authentication methods may change at runtime (Password / OTP / SSO / Biometric).  
The UI selects an auth method, and the Cubit uses the correct strategy without changing UI code.

**Examples:**
- `PasswordAuthStrategy`
- `OtpAuthStrategy`
- `SsoAuthStrategy`

---

### 2) `teller_dashboard` — **Observer Pattern**
**Purpose:** Teller dashboard with live indicators:
- Today’s transactions count
- Total deposits/withdrawals
- Alerts & notifications

**Why Observer?** The dashboard reacts to system events (e.g., `TransactionCreated`, `TransactionPosted`, `AlertRaised`).  
Multiple widgets update automatically when events occur.

---

### 3) `customer_lookup` — **Facade Pattern**
**Purpose:** Search customer by ID/phone/email and view:
- Customer profile
- Accounts summary
- Recent transactions

**Why Facade?** This screen needs several backend calls behind the scenes.  
Facade provides a **single simplified API** to the UI (e.g., `loadCustomerProfile()`), hiding complex internal operations.

---

### 4) `cash_operations` — **State Pattern**
**Purpose:** Deposit / Withdraw flow:
- validate
- post
- reverse / fail
- generate receipt

**Why State?** Cash operations move through clear states:
`Draft → Validated → Posted → Reversed/Failed`  
State pattern keeps behavior clean and prevents invalid actions (e.g., posting before validation).

---

### 5) `teller_transfers` — **Adapter Pattern**
**Purpose:** Branch transfers:
- internal transfers
- scalable to external banks / legacy gateways

**Why Adapter?** Different payment gateways or legacy systems expose different APIs.  
Adapter converts them into **one unified interface** for transfers.

---

### 6) `scheduled_transactions` — **Strategy Pattern**
**Purpose:** Scheduled / recurring transfers and payments (e.g., monthly loan installment).  
**Why Strategy?** Scheduling logic can vary at runtime:
- daily / weekly / monthly
- first business day vs same day-of-month

---

### 7) `receipts_and_printing` — **Decorator Pattern**
**Purpose:** Generate and print/export receipts (PDF/Print) with optional features:
- logo
- QR code
- extra details / audit info
- summary vs full receipt

**Why Decorator?** Add/remove receipt features dynamically without modifying the base receipt.

---

### 8) `teller_reports` — **Facade Pattern**
**Purpose:** Daily branch reports:
- daily transactions summary
- account summaries
- audit logs summary

**Why Facade?** Reports aggregate data from multiple sources.  
Facade gives the UI a simple method like `generateDailyReport()`.

---

### 9) `audit_and_activity` — **Observer Pattern**
**Purpose:** Audit logging and activity feed for teller actions.  
**Why Observer?** Any important event (deposit/withdraw/transfer) should notify the audit subsystem automatically, without tight coupling to UI screens.

---

### 10) `support_tickets` (Optional) — **State Pattern**
**Purpose:** Create and manage support tickets for customers.  
**Why State?** Ticket lifecycle has clear states:
`Open → InProgress → WaitingCustomer → Resolved → Closed`

---

## RBAC (Role-Based Access Control)

The Teller portal is protected using **RBAC Guards**, ensuring only authorized roles can access teller routes:
- allowed: `teller`, `manager`, `admin`
- denied: redirected to login (or access denied screen)

---

## Notes
- Each feature focuses on **one primary design pattern** .
- Other utilities such as validation/logging can live in `core/` as shared helpers without being counted as patterns.

---

## Tech Stack
- Flutter Web
- flutter_bloc (Cubit)
- freezed (state unions)
- get_it (dependency injection)

---

