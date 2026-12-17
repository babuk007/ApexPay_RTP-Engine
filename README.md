# Apex Payment Gateway (Enterprise Monolith)

An enterprise-grade, medium-sized payment processing monolith developed with **Java 8**, **Apache Struts 2**, and **JSP**, featuring a modern FinTech user interface.

This application is designed as a **modernization showcase**, demonstrating common legacy architectural patterns (centralized monolith, server-side session management, tightly coupled Action classes, and in-memory transactional state) while offering a visually rich user experience for customer demonstrations.

---

## 🏛️ Application Architecture

- **Runtime & Language:** Java 8 (JDK 1.8)
- **MVC Framework:** Apache Struts 2 (`struts2-core:2.5.33`)
- **Presentation Layer:** JSP (JavaServer Pages) + JSTL + Struts 2 Taglibs
- **UI Framework & Aesthetics:** Bootstrap 5.3, FontAwesome 6, Custom FinTech CSS (live credit card sync, glassmorphism cards, responsive tables)
- **Data Persistence:** In-memory DAO (`DatabaseMock.java`) simulating an ACID-compliant transaction ledger with concurrent threads
- **Packaging:** Standard Web Application Archive (`.war`)

---

## 🚀 Key Features

1. **Authentication & Session Security (`LoginAction`, `LogoutAction`)**
   - Session-aware credential validation with pre-seeded demo accounts.
   - Quick-fill credential buttons for demo presentations.

2. **Executive Financial Dashboard (`DashboardAction`, `dashboard.jsp`)**
   - Real-time settlement balance display.
   - Disbursed volume calculations and transaction velocity metrics.
   - Recent settlement feed with status badges.
   - Modernization Callout Banner highlighting cloud refactoring potential.

3. **Payment Remittance Engine (`PaymentAction`, `payment.jsp`)**
   - Interactive live card visualization syncing in real time with cardholder input.
   - Server-side balance sufficiency checks and input validation.
   - Automatic card masking (`**** **** **** 1234`) and transaction reference generation (`TXN-XXXXXX`).

4. **Digital Settlement Receipt (`success.jsp`)**
   - Print-friendly audit confirmation slip.
   - One-click reference copy and transaction summary.

5. **Transaction Ledger & Audit Trail (`TransactionHistoryAction`, `history.jsp`)**
   - Multi-field keyword search (merchant name, transaction ID, status).
   - One-click client-side CSV ledger export.

---

## 🔑 Demo Accounts

| Username | Password | Full Name | Starting Balance | Role |
| :--- | :--- | :--- | :--- | :--- |
| **`demo`** | `demo123` | Alex Mercer | $5,420.50 | Standard Business User |
| **`admin`** | `admin123` | Apex Enterprise Admin | $15,200.00 | Gateway Administrator |
| **`babu`** | `password` | Babu Kesavan | $24,750.75 | Enterprise VP / Approver |

---

## 🛠️ Building & Packaging

### Prerequisites
- JDK 8 or higher
- Apache Maven 3.6+

### Compile and Package WAR:
```bash
cd apex_payment_gateway
mvn clean package
```
This generates `target/apex_payment_gateway.war`.

### Running with Docker:
```bash
cd apex_payment_gateway
docker build -t apex-payment-gateway .
docker run -p 8080:8080 apex-payment-gateway
```
Access the application at: `http://localhost:8080/`

---

## ☁️ Modernization Assessment & Migration Pathways

This codebase is pre-configured to showcase cloud modernization assessment and automated replatforming tools (e.g., CloudShift AI Platform):

1. **Replatforming (Lift & Shift / Containerize):**
   - Package into a Docker container on Tomcat 9 and deploy immediately to **AWS ECS on Fargate**, **GCP Cloud Run**, or **Azure Container Apps**.

2. **Refactoring (Monolith Decomposition):**
   - Extract `PaymentAction` and `TransactionHistoryAction` into **Spring Boot / Micronaut** microservices (`payment-service` and `ledger-service`).
   - Transition the in-memory DAO to **Amazon Aurora PostgreSQL** or **Google Cloud SQL**.

3. **Frontend Decoupling:**
   - Replace JSP views with a decoupled **React / Vite** Single Page Application interacting with modern RESTful endpoints.
