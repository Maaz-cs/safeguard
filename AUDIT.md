# AUDIT.md — Due-Diligence Status Check
**Session date:** 2026-07-18
**Method:** Every claim below is based on reading the actual file contents and the route table in `lib/main.dart` — not on file names or the previous audit. The previous version of this file (which reported syntax errors in `login_screen.dart`, component bypasses in `register_screen.dart`/`report_form_screen.dart`/`chatbot_screen.dart`, and an emergency-red violation in the shelter screen) is **stale** — all of those defects have since been fixed in code. This version supersedes it.

**Verification pipeline caveat:** `flutter analyze` / `flutter test` could not be executed in this session's sandbox (see NOTES.md § "Verification pipeline"). This audit is a full manual read of all 16 Dart files in `lib/` plus `test/widget_test.dart`; static-analysis-only findings (info-level lints) may exist beyond what is listed here.

---

## 1. The 22 required screens

| # | Required screen | Implementation | Route | Status |
|---|---|---|---|---|
| 1 | Signup | `RegisterScreen` — `lib/screens/register_screen.dart` | `/register` | **Exists & compliant.** Uses `GuardianTextField` / `GuardianPrimaryButton`, has Confirm Password with match validation, password-strength meter using theme tokens (secondaryText/trust/success — not red), link back to Login. Entry: Welcome → "Log in / Register" → Login → "Create account". Pre-auth screen uses a plain `Scaffold` with brand AppBar (intentional: no bottom nav before auth). |
| 2 | Account Login | `LoginScreen` — `lib/screens/login_screen.dart` | `/login` | **Exists & compliant.** The old duplicate-code syntax error is gone. Guardian form components, Forgot-password dialog, guest option, Register link. Pre-auth plain `Scaffold` (same rationale as Signup). |
| 3 | Home Screen | `HomeShellScreen` — `lib/screens/home_shell_screen.dart` | `/home`, `/dashboard` | **Exists & compliant.** `GuardianPageScaffold` + 5-tab nav, feature grid covering all hubs, separated emergency-help card (emergency red, SOS/police entry only). |
| 4 | My Account | `AccountScreen` — `lib/screens/community_screens.dart` | `/account` | **Exists & compliant.** Bottom-nav tab. Settings list links to contacts, abuse info, quality analysis, impact analysis, logout. |
| 5 | Check Child Abuse Event Status | `CaseStatusScreen` — `lib/screens/case_flow_screens.dart` | `/case-status` | **Exists & compliant.** Case-ID lookup + "My reported cases" list. Entry: Home → "Case status" card. |
| 6 | Check Status (cont.) | `CaseStatusDetailScreen` — same file | `/case-status-detail` | **Exists & compliant.** Live-updating timeline (4s periodic timer advances status via `AppState.advanceCaseStatus`). Entry: case list items, Home "Active cases". |
| 7 | Check Child Abuse Event Result | `CaseResultScreen` — same file | `/case-result` | **Exists & compliant.** Outcome summary, next steps, links to Rating and Contact Us. Entry: detail screen → "View resolution outcome" (gated on Resolved). |
| 8 | Find Doctor | `DoctorSearchScreen` — `lib/screens/assistance_screens.dart` | `/doctor-search` | **Exists & compliant.** Search + verified filter, distance, specialty, contact action. Entry: Home → Support directory → hub card. |
| 9 | Police Force Help | `PoliceHelpScreen` — same file | `/police-help` | **Exists & compliant.** Emergency action card on `emergencySurface` (correct — this is the designated screen for emergency red), station directory. Entries: Home emergency card, Support directory hub. |
| 10 | Nearby Shelter Search | `ShelterSearchScreen` — same file | `/shelters` | **Exists & compliant.** The previously-flagged violation (emergency red on "Full" badge) is fixed — "Full" now uses `secondaryText`. Entry: Support directory hub. |
| 11 | Legal Aid | `LegalAidScreen` — `lib/screens/legal_screens.dart` | `/legal-aid` | **Exists & compliant.** Hub linking lawyers, FAQ, chat. Entry: Home card. (Note: the "Legal FAQ" card routes to `/contact-us`, not a dedicated FAQ page — logged as out-of-scope observation, not a compliance failure of this screen.) |
| 12 | Search Lawyers | `LawyerSearchScreen` — same file | `/lawyers` | **Exists & compliant.** Search, rating, verified chip (trust gold), book action. Entry: Legal Aid. |
| 13 | Contact Us | `ContactUsScreen` — `lib/screens/support_screens.dart` | `/contact-us` | **Exists & compliant.** Channels + message form wired to `AppState`. Entries: Legal Aid, Case Result. |
| 14 | App Guide | `AppGuideScreen` — same file | `/app-guide` | **Exists & compliant.** Bottom-nav "Guide" tab. |
| 15 | Abuse Information | `AbuseInformationScreen` — same file | `/abuse-info` | **Exists & compliant.** Entry: My Account → "Abuse information". |
| 16 | Query and Feedback | `FeedbackScreen` — same file | `/feedback` | **Exists & compliant** on colors/components/entry (Home card). Code-quality caveat: controllers created inside `build()` of a StatelessWidget — logged out of scope. |
| 17 | Rating Submit | `RatingScreen` — same file | `/rating` | **Exists & compliant.** Star rating (trust gold), comment, submits to `AppState`. Entry: Case Result → "Leave feedback". |
| 18 | Family and Urgent Contact | `FamilyContactsScreen` — `lib/screens/community_screens.dart` | `/contacts` | **Exists & compliant.** Add/list contacts, primary chip. Entries: Community Support, My Account. |
| 19 | Help Post | `HelpPostScreen` — same file | `/help-posts` | **Exists & compliant.** Request form + community feed. Entry: Community Support. |
| 20 | Fund Collection for Needy Children | `DonationCampaignsScreen` — same file | `/donations` | **Exists & compliant.** Campaigns, progress bars (success green), verified chips, donate action. Entry: Community Support. |
| 21 | App Quality Justification Analysis | `QualityAnalysisScreen` — `lib/screens/analytics_screens.dart` | `/quality-analysis` | **Exists & compliant.** Metric cards + bar chart, all theme tokens. Entry: My Account → "App Quality Analysis". |
| 22 | App Impact Analysis | `ImpactAnalysisScreen` — same file | `/impact-analysis` | **Exists & compliant.** Same pattern. Entry: My Account → "App Impact Analysis". |

**Tally: 22 compliant / 0 non-compliant / 0 missing.**

Supporting screens not in the required list (also verified): `WelcomeScreen` (`/`), `ReportFormScreen` (`/report`, now on `GuardianPageScaffold` with the shared 5-tab bar — old audit's "raw Scaffold, no bottom bar" finding is fixed), `ChatbotScreen` (`/chat`, now on `GuardianPageScaffold` — old 3-tab custom bar is gone), `HelpDirectoryHubScreen` (`/help-directory`, new hub fixing the old dead-end where the route went straight to doctor search). The unreachable `DashboardScreen` from the old audit has been deleted; a repo-wide search finds zero remaining references.

---

## 2. Repo-wide `#D9584C` (emergency red) sweep

Exhaustive case-insensitive search of the whole repo for `D9584C`: the literal appears in **exactly one source location** — `lib/theme.dart:10` (`GuardianTheme.emergency`; `GuardianTheme.error` is an alias of it at line 29, feeding the ColorScheme `error` slot, which is standard Material error wiring). All other hits are documentation (NOTES.md, the old AUDIT.md text).

Every code usage of the token (searched as `GuardianTheme.emergency` / `emergencySurface` / `error*`):

| Location | Usage | Verdict |
|---|---|---|
| `theme.dart:10, 29–32, 113–114` | Token definition, `error` alias, input error borders | Canonical definition — OK |
| `welcome_screen.dart:80–81` | "Immediate danger?" SOS card + SOS icon | SOS entry point — **OK** |
| `register_screen.dart:395` | "URGENT SOS" pill button | SOS action — **OK** |
| `chatbot_screen.dart:116, 120` | SOS-active warning banner (shown only when `isSosActive`) | SOS status — **OK** |
| `home_shell_screen.dart:56, 59` | "Emergency help" card routing to `/police-help` | Police-help entry point — **OK** |
| `assistance_screens.dart:78` | Police Help "Emergency action" card | Police Help — **OK** |

**No violations found.** No raw `Colors.red` / `Colors.green` usage anywhere in `lib/`; the only hardcoded `Color(0x...)` literals live in `theme.dart`.

Judgment call (also in NOTES.md): SOS entry points on Welcome/Home/Register and the SOS-active banner in Chat are treated as legitimate "SOS actions" under the emergency-only rule, since the rule's intent (per `guardian_standard/DESIGN.md`: "Reserved strictly for SOS triggers and critical warnings") covers SOS affordances wherever they appear, not just the Police Help screen body.

---

## 3. Canonical component set

`lib/widgets/guardian_components.dart` is the **single source** for: `GuardianPageScaffold`, `GuardianBottomNavigationBar` (5 tabs: Home/Report/Support/Account/Guide), `GuardianCard`, `GuardianPrimaryButton`, `GuardianSecondaryButton`, `GuardianStatusChip`, `GuardianSectionHeader`, `GuardianTextField`, `GuardianLoadingState`, `GuardianEmptyState`. A repo-wide search for `class Guardian`, `BottomNavigationBar(`, and `Scaffold(` confirms **no screen defines a local duplicate or divergent copy** of any of these.

Remaining intentional divergences (documented, not duplicates):

- `WelcomeScreen`, `LoginScreen`, `RegisterScreen` use a plain `Scaffold` instead of `GuardianPageScaffold` — these are pre-auth screens that must not show the bottom tab bar; all colors/typography still come from `GuardianTheme`. If desired later, they could switch to `GuardianPageScaffold(showBottomNavigation: false)` for uniformity — cosmetic, not a defect.
- Raw `ElevatedButton`/`OutlinedButton` appear only for: dialog actions (Login forgot-password, Report submit dialog), the Register SOS pill (per DESIGN.md, SOS is a distinct pill-shaped component), and the Report wizard's side-by-side Prev/Next controls (the shared buttons are full-width by design and can't sit in a row). All are styled with theme tokens.
- `ChatbotScreen`'s message input is a raw `TextField` (chat composer, not a form field) and `ReportFormScreen` uses raw `TextFormField`s inside its wizard steps — both inherit the app-level `InputDecorationTheme`, so visual tokens are consistent. A future pass could migrate the report wizard to `GuardianTextField`.

All 19 routed screens other than the three pre-auth screens use `GuardianPageScaffold`, which supplies the shared `GuardianBottomNavigationBar` by default.
