# ☠️ THE ZYPHOR DEVELOPMENT POLICY

**Last Updated: December 26, 2026 at 10:48 AM (Philippine Standard Time)**

*One project. One standard. One shared responsibility.*

Zyphor OS follows one fundamental principle:

> **Respect the project, respect its contributors, and respect the users.**

Authored and maintained by **Mark Jason Espelita**, Creator and Lead OS Maintainer of Zyphor Operating System.

---

## 🤖 AI USAGE

AI tools are welcome for research, learning, debugging, and development assistance.

- Understand everything you contribute.
- Disclose all AI usage.
- Take responsibility for AI-assisted work.

**AI is a tool, not a replacement for understanding.**

---

## 🛠️ DEVELOPMENT STANDARDS

- One task, one branch.
- No direct commits to `main` except hotfix. Pull requests are required.
- Keep changes focused and organized.
- Delete merged branches.
- All contributions must follow project standards.

**Keep the repository clean and maintainable.**

---

## 📅 MEETINGS

- Attend meetings when expected.
- Notify the team if you cannot attend.
- Real-life responsibilities come first.
- Demonstrable progress is encouraged.

---

## 🏠 USER CONFIGURATIONS

User environments must always be respected.

- `/home` and `/etc` are critical directories.
- Never unnecessarily overwrite, delete, or reset user configurations.
- Preserve existing environments and personal data.

**The user's machine is their home. Treat it accordingly.**

---

## 🔄 FEATURE REVERSIBILITY

Every feature must be designed with recovery in mind.

- Provide rollback instructions.
- Ensure clean installation and removal.
- Avoid orphaned files, services, and processes.
- Never delete user data or personal configurations during removal.

**If a feature can be installed, it should have a responsible removal path.**

---

## ⚰️ DEVELOPMENT HISTORY

- No unnecessary onboarding procedures. Read the documentation, understand the project, and follow its contribution guidelines.
- The old `/DEVLOG` has been retired. Its development history remains part of Zyphor's journey.

---

## 🕖 PACKAGE RELEASE SCHEDULE

**Regular release window: 7:00 PM – 9:00 PM (UTC+8).**

Updates normally include features, improvements, bug fixes, security patches, and package maintenance.

Critical issues and security updates may be released at any time when necessary. User safety and system stability take priority over schedules.

---

## 📦 PACKAGE CHANNELS

Zyphor OS uses multiple package channels to organize software distribution, maintenance, testing, and security updates.

Each package is published to its respective channel based on its purpose, stability, and intended audience. This approach allows us to manage updates more precisely while maintaining system reliability and user safety.

### 🟢 STABLE / CODENAME

The primary channel for regular users.

- Contains packages approved for general distribution.
- Includes stable features, improvements, and general package releases.
- Packages must meet the project's stability and compatibility standards.
- This channel may use the current Zyphor OS release codename.

**This is the recommended channel for everyday users.**

### 🔄 UPDATES

The channel for general maintenance and package updates.

- Contains updates and improvements to existing packages.
- May include bug fixes, compatibility improvements, and maintenance releases.
- Helps deliver necessary package updates without waiting for a new ISO release.
- Packages are evaluated before being distributed through the appropriate channel.

**Its purpose is to keep existing installations maintained and up to date.**

### 🔒 SECURITY

The channel dedicated to security-related package releases.

- Contains security patches and vulnerability fixes.
- Prioritizes protecting users against known security issues.
- Allows security updates to be distributed independently of regular feature releases.
- Critical security fixes may be published outside the regular release schedule.

**User security takes priority over the regular development and release schedule.**

### 🧪 TESTING

The channel intended for security testers, package testers, developers, and experienced users who want to help evaluate upcoming packages.

- Contains pre-release, nearly ready, or newly prepared packages.
- Allows contributors and testers to identify bugs, compatibility issues, regressions, and potential security concerns.
- Packages may be promoted to other channels after evaluation and approval.
- Testing packages are not guaranteed to be stable or suitable for production environments.

<ins>⚠️ IMPORTANT WARNING</ins>

Packages in the Testing channel may contain bugs, incomplete implementations, breaking changes, or unresolved compatibility issues. Installing them may cause application failures, package conflicts, system instability, or even prevent parts of your system from functioning correctly.

**Use the Testing channel at your own risk.** It is intended for users who understand the potential consequences of installing pre-release software. Back up important data before testing and avoid using it on critical production systems.

### 🚧 GOOFY (UNSTABLE)

The experimental channel intended strictly for developers, contributors, and testers who want to explore early, unfinished packages and prototypes.

- Contains experimental, actively changing, or unfinished packages that are not yet ready for the Testing channel.
- Allows developers to share work-in-progress builds, test new ideas early, and gather feedback before formal evaluation.
- Packages in Goofy may change frequently, be heavily reworked, or never make it to a final release.
- Not suitable for regular users, daily drivers, or production environments.

<ins>⚠️ IMPORTANT WARNING</ins>

Packages in the Goofy channel are **UNSTABLE**. They may contain severe bugs, missing features, breaking changes, or cause system instability and data loss. They may even break your system entirely.

**Enable the Goofy channel strictly at your own risk.** Do not use it on your main or work computer. Only turn it on if you fully understand the risks, maintain proper backups, and want to actively help test and develop Zyphor OS.

### ⬆️ PACKAGE PROMOTION

Packages move through Zyphor OS in a structured pipeline to ensure stability before reaching everyday users:

- **Goofy (Unstable) → Testing:** Experimental packages begin in Goofy. Once a package is functional and ready for formal validation, it may be promoted to Testing.
- **Testing (1-Week Validation):** Every new package, update, and bug fix stays in Testing for **at least 1 week** so testers can check for bugs, compatibility issues, and security concerns. *(Routine updates and minor fixes may enter Testing directly without passing through Goofy.)*
- **Testing → Stable / Updates / Security:** If no serious issues are found after the review period, the package is **promoted** to its proper channel (**Stable**, **Updates**, or **Security**) for normal users.
- If issues are found, the package is fixed and returned to Testing for another review period.
- Critical security fixes may be promoted sooner when user safety requires it.

**Nothing reaches normal users before it has been tested. Stable stays stable; Goofy is for experiments.**

### 📜 CHANNEL MANAGEMENT

- Packages must be published according to their intended purpose and respective channel.
- Not every package needs to be published across all channels.
- Package promotion between channels is subject to evaluation and approval.
- Security fixes must not be unnecessarily delayed by regular feature release schedules.
- Channel organization allows the Zyphor OS Team to maintain better control over package distribution, stability, and maintenance.

**Different channels serve different purposes, but all share one responsibility: delivering reliable and maintainable software to Zyphor OS users.**

---

## 🗓️ FRESH ISO RELEASE SCHEDULE

**Regular release schedule: Once every month.**

Fresh Zyphor OS ISO images are normally released monthly to provide users with refreshed installation media containing accumulated improvements, package updates, bug fixes, security patches, and system enhancements.

Repository updates will continue on a **weekly basis**, ensuring that existing installations receive ongoing package maintenance without having to download and reinstall a fresh ISO.

Bug fixes and security patches may be released at any time, including outside the regular schedule. Verified fixes can be promoted from testing whenever they are ready, without waiting for the next monthly ISO release.

Emergency ISO releases may also be scheduled whenever necessary, particularly when critical installation issues or other significant problems require an updated installation image.

**This revised release policy replaces the previous Saturday-based ISO release schedule.**

System stability, timely maintenance, thorough testing, and release quality remain our priorities.

---

## 📜 CONTRIBUTOR RESPONSIBILITY

By contributing, you agree that:

- Your work is original or properly licensed and attributed.
- You have the legal right to submit your contributions.
- You understand the code and changes you submit.
- Your contributions may be distributed under the applicable project license.
- You grant the Zyphor OS Team permission to modify, adapt, improve, and maintain your contributions as necessary for the project.
- You respect the project's development standards and licensing requirements.

---

## 📋 CONTRIBUTOR INACTIVITY POLICY

- Inactivity is normal. The Lead OS Maintainer cannot force contributors to remain active.
- All previous contributions must be preserved and must not be removed due to inactivity.
- Inactive contributors are always welcome to return.
- The Lead OS Maintainer will take over tasks left unattended.
- The Lead OS Maintainer has the right to appoint or reselect component maintainers when necessary.

---

## ☠️ FINAL NOTICE

Zyphor OS welcomes contributors, collaboration, experimentation, and constructive criticism.

We don't expect perfection. We expect responsibility, transparency, respect, and a willingness to learn.

Build responsibly. Protect users. Respect contributors. Keep improving.

Made with serious engineering standards, and a shared passion for Linux.

**— Mark Jason Espelita**  
*Creator and Lead OS Maintainer | Zyphor Operating System*