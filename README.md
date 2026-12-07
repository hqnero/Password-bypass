# Password Bypass

A lightweight standalone Windows executable (`password_bypass.exe`) designed for generating custom passwords, building wordlists, and testing password strength. 

Created by **hanero**.

---

## Features

* **Local Account Protection:** Optional user profile creation (`account.dat` saved in the application directory) that greets the user and locks the tool behind a password on subsequent launches.
* **Customizable Password & Wordlist Generator:**
  * Specify custom password length.
  * Toggle letters (`A-Z`, `a-z`) and special characters (`!@#$%^&*`) on or off.
  * Generates batches of **50 unique combinations** per run with a `0.1s` interval for clean console output.
* **Standalone Executable:** Ready to run out of the box on Windows without additional installations or dependencies.

---

## Getting Started

### Prerequisites
* Windows OS (Windows 7 / 8 / 10 / 11)

### Installation & Usage
1. Download the latest `password_bypass.exe` from the [Releases](https://github.com/your-username/password-bypass/releases) page (or clone the repository).
2. Place `password_bypass.exe` in its own dedicated folder (so the `account.dat` config file stays organized).
3. Double-click `password_bypass.exe` to launch the program.
4. Choose an option from the main menu:
   * `1` — **Create account:** Set up a username and password to restrict access to the tool.
   * `2` — **Generate password:** Configure character sets and length to output 50 generated passwords.
   * `3` — **Exit:** Close the application.

---

## Disclaimer

This tool is developed strictly for **educational purposes, authorized security auditing, and personal password generation**. Do not use generated wordlists or tools against systems without explicit permission from the owner. The author is not responsible for any misuse or damage caused by this program.
