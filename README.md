<div align="center">
  <img src="assets/sahara_banner.png" alt="SAHARA - Empowering Care" width="100%" />

  # 🌟 SAHARA 🌟
  **[Financial Care for Your Loved Ones](https://sahara-care.me/)**

[![FlutterFlow](https://img.shields.io/badge/FlutterFlow-Ready-blue?style=for-the-badge&logo=flutter)](https://flutterflow.io/)
[![Supabase](https://img.shields.io/badge/Supabase-Backend-47C78E?style=for-the-badge&logo=supabase)](https://supabase.com/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15+-336791?style=for-the-badge&logo=postgresql)](https://postgresql.org/)
[![Gemini AI](https://img.shields.io/badge/AI-Google_Gemini-8E75B2?style=for-the-badge)](https://deepmind.google/technologies/gemini/)
[![Twilio](https://img.shields.io/badge/Auth-Twilio_WhatsApp-F22F46?style=for-the-badge&logo=twilio)](https://twilio.com/)
[![Email Auth](https://img.shields.io/badge/Auth-Email-ea4335?style=for-the-badge&logo=gmail&logoColor=white)](#)
[![DigitalOcean](https://img.shields.io/badge/Hosting-DigitalOcean-0080FF?style=for-the-badge&logo=digitalocean&logoColor=white)](https://www.digitalocean.com/)
[![Appsmith](https://img.shields.io/badge/Admin_Panel-Appsmith-FF6D28?style=for-the-badge&logo=appsmith&logoColor=white)](https://www.appsmith.com/)
  <br/>

  > **[🗺️ View the Interactive Sahara Flow Web App](https://sahara-flow.vercel.app/)** <br/>
  > *Explore the complete 33-screen user journey and database schema in our monitor-first visualization helper.*
</div>

<br/>

## 📖 About SAHARA
**SAHARA** is an advanced financial caretaking mobile application designed to bridge the gap between financial independence and secure oversight. Whether managing funds for dependents, elderly family members, or individuals needing financial guidance, SAHARA provides a dual-role ecosystem (Guardian & Ward) with fine-grained spend controls, automated top-ups, KYC verification, and AI-powered financial insights.

Built with **FlutterFlow** and powered by a robust **Supabase (PostgreSQL)** backend, SAHARA offers a seamless, premium fintech experience.

---

## ✨ Key Features

### 🛡️ For Guardians (Oversight & Management)
*   **Dual-Role Dashboard:** Monitor multiple dependents (wards) from a single unified interface.
*   **Granular Spend Controls:** Set daily/monthly limits and toggle category-specific spending (e.g., block ATM withdrawals, allow only pharmacy).
*   **Merchant Whitelisting:** Enforce spending only at pre-approved, trusted merchants.
*   **Real-time Approvals:** Receive instant push notifications for fund requests and approve/deny with one tap.
*   **Instant Top-ups:** Fund ward wallets atomically with secure transaction logging.
*   **AI Financial Assistant:** Ask Sahara AI for spending insights, monthly reports, and budget recommendations.

### 💳 For Wards (Independence & Safety)
*   **Personal Virtual Card:** Dedicated wallet with a virtual card for secure transactions.
*   **Request Funds:** Request money for specific categories with custom notes.
*   **Transaction History:** Track personal spending, categorized automatically.
*   **Secure Linking:** Link to a guardian securely via a 6-digit OTP invite code verified through WhatsApp.

---

## 🏛️ Architecture & Tech Stack

SAHARA leverages a modern serverless architecture for maximum scalability and security:

*   **Frontend:** [FlutterFlow](https://flutterflow.io/) (Dart/Flutter) for a high-performance, dynamic UI with complex lottie animations and micro-interactions.
*   **Backend as a Service:** [Supabase](https://supabase.com/)
    *   **PostgreSQL 15+:** Heavily normalized database with 13 core tables.
    *   **Row Level Security (RLS):** Strict, mathematically sound security policies ensuring users can only access authorized data.
    *   **RPC Functions & Triggers:** Complex atomic transactions (transfers, approvals) and triggers (is_linked syncing) run securely inside the database.
*   **Authentication:** Supabase Auth integrated with **Twilio WhatsApp Verify** for passwordless, secure OTP login.
*   **AI Integration:** **Google Gemini API** for the client-side `AiAssistantChatScreen`.
*   **Storage:** Secure Supabase Storage buckets (Public for avatars, Private for KYC documentation).

---

## 🔄 App Flow & Storyboard

SAHARA features a comprehensive 33-screen journey, ensuring zero dead ends and smooth transitions. 

### 1. Onboarding & KYC Flow
`Splash` ➔ `Role Selection (Guardian/Ward)` ➔ `WhatsApp OTP Auth` ➔ `KYC Identity Details` ➔ `KYC Document Upload (CNIC)` ➔ `Liveness Check (Selfie)` ➔ `Approval`

### 2. Secure Linking Flow (Guardian ➔ Ward)
**Guardian:** `Generate Code` ➔ Shares via WhatsApp  
**Ward:** `Enter Invite Code` ➔ `Verify OTP` ➔ `Linked Success`

### 3. Core Financial Loop
**Ward:** `Request Money (Category & Note)` ➔ Request Pending  
**Guardian:** `Notification Received` ➔ `Review Request` ➔ `Approve` ➔ Triggers atomic `process_transfer` RPC ➔ Funds instantly available in Ward's wallet.

<br/>


---

## 🗄️ Database Schema

The SAHARA database is highly normalized to prevent floating-point errors (storing all currency in `paise` integers) and enforce referential integrity. 

**Core Tables:**
*   `profiles`: Base identity and roles (`guardian` or `ward`).
*   `wallets`: 1:1 mapped to profiles holding balances.
*   `guardian_ward_links`: Junction table establishing the caretaking relationship.
*   `spend_controls` & `category_spend_rules`: The engine for financial oversight limits.
*   `transactions` & `fund_requests`: Complete audit trail of money movements.

Instead of heavy frontend joins, the architecture uses **Server-Side Views** (e.g., `v_page_guardian_dashboard_wards`, `v_page_transaction_history`) to serve flat, pre-aggregated data directly to FlutterFlow list views, ensuring lightning-fast load times.

---

## 📱 Feature Showcase

| **Guardian Dashboard** | **Ward Wallet** | **Spend Controls** |
|:---:|:---:|:---:|
| Complete overview of dependents, balances, and pending requests. | Simplified view for dependents to track funds and request money. | Granular control over categories, limits, and card freezing. |

| **Transaction Detail** | **AI Assistant** | **Merchant Whitelist** |
|:---:|:---:|:---:|
| Searchable history with receipts. | Integrated Gemini AI for financial advice. | Strict lock-down to approved vendors. |

---

## 🚀 Setup & Installation

### Prerequisites
1.  **FlutterFlow** Account (Pro required for custom code/deployment)
2.  **Supabase** Project
3.  **Twilio** Account with WhatsApp Verify Service SID
4.  **Google AI Studio** API Key (for Gemini)

### Backend Deployment
1.  Navigate to your Supabase SQL Editor.
2.  Run the master SQL schema file (`sahara_supabase_schema.sql`).
3.  Run the RLS policies script (`sahara_rls_policies.sql`).
4.  Execute the final RPC blocks (`block_a_functions.sql`).

### Frontend Configuration
1.  Connect FlutterFlow to Supabase via `Settings > Supabase` using your Project URL and Anon Key.
2.  Enable Supabase Realtime for: `fund_requests`, `wallets`, `notifications`, `transactions`.
3.  Deploy the Custom Actions/Widgets for Gemini AI and chart rendering.
4.  Set up the Twilio integration in Supabase Auth (Phone provider).

---
*Built with ❤️ for financial empowerment and care.*
