# ☠️ THE ZYPHOR DEVELOPMENT POLICY

**Last Updated: December 14, 2026 at 10:42 AM (Philippine Standard Time)**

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

- Contains experimental, pre-release, or newly prepared packages.
- Allows contributors and testers to identify bugs, compatibility issues, regressions, and potential security concerns.
- Packages may be promoted to other channels after evaluation and approval.
- Testing packages are not guaranteed to be stable or suitable for production environments.

<ins>⚠️ IMPORTANT WARNING</ins>

Packages in the Testing channel may contain bugs, incomplete implementations, breaking changes, or unresolved compatibility issues. Installing them may cause application failures, package conflicts, system instability, or even prevent parts of your system from functioning correctly.

**Use the Testing channel at your own risk.** It is intended for users who understand the potential consequences of installing experimental software. Back up important data before testing and avoid using it on critical production systems.

### ⬆️ PACKAGE PROMOTION
 
Every new package, update, and bug fix is first published to the **Testing** channel.
 
- Packages stay in Testing for **at least 1 week** so testers can check for bugs, compatibility issues, and security problems.
- If no serious issues are found, the package is **promoted** to its proper channel (Stable, Updates, or Security) for normal users.
- If issues are found, the package is fixed and returns to Testing for another review period.
- Critical security fixes may be promoted sooner when user safety requires it.
 
**Nothing reaches normal users before it has been tested.**

### 📜 CHANNEL MANAGEMENT

- Packages must be published according to their intended purpose and respective channel.
- Not every package needs to be published across all channels.
- Package promotion between channels is subject to evaluation and approval.
- Security fixes must not be unnecessarily delayed by regular feature release schedules.
- Channel organization allows the Zyphor OS Team to maintain better control over package distribution, stability, and maintenance.

**Different channels serve different purposes, but all share one responsibility: delivering reliable and maintainable software to Zyphor OS users.**

---

## 🗓️ FRESH ISO RELEASE SCHEDULE

**Regular release schedule: Every Saturday of the month.**

Fresh Zyphor OS ISO images are normally released every Saturday to provide users with the latest features, improvements, bug fixes, security patches, and system updates.

Emergency releases may be scheduled on Friday or earlier when necessary, particularly when the Lead OS Maintainer is unavailable on Saturday.

**This release policy has been in effect since November 14, 2026, and is being formally restated for clarity and consistency.**

System stability, timely maintenance, and release quality remain our priorities.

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
