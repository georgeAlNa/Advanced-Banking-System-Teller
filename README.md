
Below are the design patterns applied in the Teller Web app, what problem each one solves, and how it was implemented in code.

---

### 1) Strategy Pattern — `teller_auth` (Teller Login)

**Why Strategy?**  
Teller login can be performed using different methods (Password / OTP / SSO). We want to **switch the login algorithm at runtime** without filling the Cubit with large `if/else` blocks.

**How it works in this project**  
- A common interface defines the contract of any login method.
- Each login method is implemented as a separate strategy class.
- A factory chooses the correct strategy based on the selected `AuthMethod`.
- The Cubit remains clean: it only requests a strategy and calls `login()`.

**Key files**
- `features/auth/logic/services/auth_method.dart`  
  Defines the selected login method (password / otp / sso).
- `features/auth/logic/services/auth_strategy.dart`  
  Strategy interface.
- `features/auth/logic/services/password_auth_strategy.dart`  
  Concrete strategy (Password).
- `features/auth/logic/services/otp_auth_strategy.dart`  
  Concrete strategy (OTP).
- `features/auth/logic/services/sso_auth_strategy.dart`  
  Concrete strategy (SSO).
- `features/auth/logic/services/auth_strategy_factory.dart`  
  Creates the right strategy.
- `features/auth/logic/cubit/teller_auth_cubit.dart`  
  Uses the factory to execute the chosen strategy.

**Runtime flow**
1. UI selects a method (tabs: Password / OTP / SSO).
2. `TellerAuthCubit` calls `AuthStrategyFactory.create(...)`.
3. The factory returns a concrete strategy.
4. Cubit calls `strategy.login()`.
5. Emits `success(session)` or `error(message)`.

**Benefits**
- Easy to add new login methods later (e.g., Biometric) without touching Cubit logic.
- Better testability: each strategy can be unit-tested independently.

---

### 2) Observer Pattern — `teller_dashboard` (Live Dashboard)

**Why Observer?**  
The dashboard must update automatically when events happen in the system:
- a transaction is created/posted
- an alert is raised
- branch activity changes

We want **multiple widgets** (KPIs, recent activity, alerts) to refresh when events occur, without tight coupling.

**How it works in this project**  
- `DashboardEventBus` acts as the **Publisher** (broadcast stream).
- `DashboardEventListener` acts as the **Subscriber**.
- The listener forwards incoming events to `TellerDashboardCubit.updateFromEvent(...)`.
- The UI updates automatically via Bloc state changes.

**Key files**
- `features/dashboard/logic/services/dashboard_event_bus.dart`  
  Publisher: exposes `stream` and `publish(event)`.
- `features/dashboard/logic/services/dashboard_events.dart`  
  Event types (e.g., `TransactionCreated`, `AlertRaised`).
- `features/dashboard/logic/services/dashboard_event_listener.dart`  
  Subscriber: listens to events and calls the Cubit.
- `features/dashboard/logic/cubit/teller_dashboard_cubit.dart`  
  Updates the snapshot based on events.
- `features/dashboard/presentation/screens/teller_dashboard_screen.dart`  
  UI + simulate buttons that publish events + the latest withdraw/deposit operation.

**Runtime flow**
1. A feature publishes an event (`eventBus.publish(...)`).
2. Listener receives it via stream subscription.
3. Listener calls `cubit.updateFromEvent(event)`.
4. Cubit emits a new state → dashboard UI rebuilds.

**Benefits**
- No direct dependency between deposit/withdraw screens and dashboard widgets.
- Adding new event types is simple and scalable.

---

### 3) State Pattern — `teller_deposit` & `teller_withdraw` (Transaction Flow)

**Why State?**  
Deposit/withdraw processes go through clear states:
- Ready (form input)
- Submitting (API request in progress)
- Success (receipt view)
- Error (show message and allow retry)

Using a State Pattern ensures each state has explicit behavior and UI rendering.

**How it works in this project**  
We model the feature using **union states** (typically via `freezed`) such as:
- `ready(...)`
- `submitting(...)`
- `success(data)`
- `error(message, ...)`

The screen displays different widgets depending on the current state:
- Form view during `ready`
- Loading/disabled submit during `submitting`
- Receipt view during `success`
- SnackBar + fallback to `ready` after `error`

**Key files (example paths)**
- `features/deposit/logic/cubit/teller_deposit_cubit.dart`
- `features/deposit/logic/cubit/teller_deposit_state.dart`
- `features/deposit/presentation/screens/teller_deposit_screen.dart`
- `features/withdraw/logic/cubit/teller_withdraw_cubit.dart`
- `features/withdraw/logic/cubit/teller_withdraw_state.dart`
- `features/withdraw/presentation/screens/teller_withdraw_screen.dart`

**Benefits**
- Clear, predictable flow and UI.
- Avoids messy boolean flags like `isLoading`, `hasError`, etc.
- Easy to add future states (e.g., `requiresApproval`).

---

### 4) Facade Pattern — `pending_approvals` (Simplified Access Layer)

**Why Facade?**  
The Pending Approvals screen needs multiple concerns:
- Fetch pending approvals (with pagination)
- Normalize/parse response models
- Provide simple data to the Cubit/UI

A Facade provides a **single, simplified API** to the feature logic while hiding internal details (remote data source, mapping, pagination).

**How it works in this project**
- UI calls the Cubit (e.g., `load(page)`).
- Cubit calls a single “facade-like” entry method (either a dedicated Facade service or a Repo method that behaves as a facade).
- All the complexity (request building, parsing, pagination mapping) stays behind that simplified call.

**Suggested / typical key files**
- `features/pending_approvals/data/datasources/pending_approvals_remote_data_source.dart`
- `features/pending_approvals/data/models/pending_approvals_response_model.dart`
- `features/pending_approvals/data/repos/pending_approvals_repo_impl.dart`
- `features/pending_approvals/logic/cubit/pending_approvals_cubit.dart`
- `features/pending_approvals/presentation/screens/pending_approvals_screen.dart`

**Benefits**
- Keeps Cubit and UI clean and focused.
- Easier to maintain when API changes (only facade/repo layer changes).
- Fits well with pagination-based endpoints.

---

## Quick Mapping

| Feature             | Design Pattern | Purpose                                                     |
|---------------------|----------------|-------------------------------------------------------------|
| `teller_auth`       | Strategy       | Switch login method runtime (Password/OTP/SSO)              |
| `teller_dashboard`  | Observer       | Live UI updates based on emitted events                     |
| `teller_deposit`    | State          | Clear transaction workflow (ready/submitting/success/error) |
| `teller_withdraw`   | State          | Same workflow with withdrawal-specific rules                |
| `pending_approvals` | Facade         | Provide simplified access to complex API + pagination       |

---
