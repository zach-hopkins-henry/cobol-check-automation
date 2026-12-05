# COBOL Check Unit Testing & Mainframe CI/CD Automation

An automated **Mainframe DevOps & Unit Testing** pipeline built with **COBOL, COBOL Check, JCL, Zowe CLI, and GitHub Actions**. It enables isolated, test-driven development (TDD) for enterprise COBOL business logic by mocking external file/mainframe dependencies and automatically executing unit test suites on every GitHub push and Pull Request.

---

## Architecture & Automated CI/CD Pipeline

```text
[Developer Push / Pull Request]
               │
               ▼
┌──────────────────────────────────────────────────────────┐
│                  GitHub Actions CI/CD                    │
│                                                          │
│  1. Checkout COBOL Source & COBOL Check Test Suites      │
│  2. COBOL Check Preprocessor injects mock assertions     │
│     into target COBOL source paragraphs                  │
│  3. Compiles & executes test runner (GnuCOBOL / z/OS)    │
│  4. Parses test assertions & blocks merge on failure     │
└──────────────────────────────────────────────────────────┘
               │
               ▼  (Optional Mainframe Deployment via Zowe CLI)
[IBM z/OS Mainframe (PDS Datasets • JCL • JES Spool)]
```

## Key Technical Features
* **Isolated COBOL Unit Testing (`COBOL Check`):** Writes readable, expressive `TESTSUITE` and `TESTCASE` assertions (`EXPECT ... TO BE ...`) targeting individual COBOL paragraphs without requiring live CICS regions or VSAM datasets during unit runs.
* **Automated Dependency Mocking:** Stubs external `CALL` subprograms and file I/O statements so edge cases, boundary values, and error-handling paths are verified deterministically.
* **Shift-Left Mainframe CI/CD (`GitHub Actions`):** Runs full COBOL compilation and test execution automatically on every commit—bringing modern software engineering quality gates to legacy mainframe workloads.
* **Zowe CLI Mainframe Integration:** Structured for seamless dataset upload and batch JCL execution against IBM z/OS via **Zowe CLI** and **z/OSMF**.

## Tech Stack
* **Languages & Testing:** Enterprise COBOL, GnuCOBOL, COBOL Check, JCL
* **DevOps & Mainframe Tooling:** GitHub Actions, Zowe CLI, z/OSMF, VS Code (IBM Z Open Editor)
