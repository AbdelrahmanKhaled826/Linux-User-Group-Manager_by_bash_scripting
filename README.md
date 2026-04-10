# 🖥️ Linux User & Group Manager

<div align="center">

![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)
![Version](https://img.shields.io/badge/Version-1.0.0-orange?style=for-the-badge)

**A terminal-based interactive menu for managing Linux users and groups — no GUI needed.**

[Features](#-features) • [Getting Started](#-getting-started) • [Menu Options](#-menu-options) • [How It Works](#-how-it-works) • [Known Issues](#-known-issues--improvements)

</div>

---

## 📸 Preview

```
=========================================================
                     MAIN-MENU
==========================================================
1.  Add User          - Add a user to the system.
2.  Modify User       - Modify an existing user.
3.  Delete User       - Delete an existing user.
4.  List Users        - List all users on the system.
5.  Add Group         - Add a user group to the system.
6.  Modify Group      - Modify a group and its list of members.
7.  Delete Group      - Delete an existing group.
8.  List Groups       - List all groups on the system.
9.  Disable User      - Lock the user account.
10. Enable User       - Unlock the user account.
11. Change Password   - Change Password of a user.
12. About             - Inform about this program.
13. Exit              - Out from program
=========================================================

ENter Your Choice:.....
```

---

## ✨ Features

- 📋 **Interactive numbered menu** — no flags or arguments needed
- ✅ **Input validation** — empty-input guards and existence checks on every prompt
- 🔁 **Retry loops** — re-prompts automatically on invalid or duplicate names
- 👥 **Full user lifecycle** — create, modify, disable, enable, delete, and list users
- 🗂️ **Full group lifecycle** — create, rename, add/remove members, delete, and list groups
- 🔒 **Account locking** — lock and unlock user accounts without deleting them
- 🔑 **Password management** — change any user's password from the menu
- 🖥️ **Zero dependencies** — uses only standard Linux utilities

---

## 🚀 Getting Started

### Prerequisites

- Linux operating system (RHEL, CentOS, Fedora, Debian, Ubuntu, etc.)
- Bash 4.0 or newer
- `sudo` or root access

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/AbdelrahmanKhaled826/Linux-User-Group-Manager_by_bash_scripting.git

# 2. Navigate to the project directory
cd linux-user-manager

# 3. Make the script executable
chmod +x user_manager.sh

# 4. Run with root privileges
sudo ./user_manager.sh
```

> ⚠️ **Root required:** All write operations (add, modify, delete, lock, change password) require `sudo` or running as root. Read operations (list users, list groups, about) work without root.

---

## 📋 Menu Options

### 1️⃣ Add User
Creates a new Linux user account with a home directory.

- Prompts for a username and validates it is not empty
- Checks `/etc/passwd` to ensure the username does not already exist
- Prompts for a password
- Runs `adduser` to create the account and sets the password

```bash
# Underlying commands
sudo adduser <username>
echo "<pass>" | sudo passwd "<username>" --stdin
```

---

### 2️⃣ Modify User
Modifies properties of an existing user. Presents a sub-menu with four options:

| Option | What it changes | Command used |
|--------|----------------|--------------|
| 1) Change username | Renames the login name | `usermod -l` |
| 2) Change home directory | Moves home to a new path | `usermod -d -m` |
| 3) Change shell | Sets a new default shell | `usermod -s` |
| 4) Change comment | Updates the GECOS field | `usermod -c` |

- Validates the target user exists before showing the sub-menu
- For rename: checks the new name is not already taken

---

### 3️⃣ Delete User
Permanently removes a user account from the system.

- Validates the user exists before proceeding
- Runs `userdel` to remove the account
- The home directory is **kept** by default (can be extended with `-r` flag)

```bash
sudo userdel <username>
```

---

### 4️⃣ List Users
Displays all user accounts registered on the system.

- Reads directly from `/etc/passwd`
- Prints all usernames (including system accounts)
- No root required

```bash
cut -d: -f1 /etc/passwd
```

---

### 5️⃣ Add Group
Creates a new user group on the system.

- Validates the group name is not empty
- Checks `/etc/group` to ensure the group does not already exist
- Runs `groupadd` to create the group

```bash
sudo groupadd <groupname>
```

---

### 6️⃣ Modify Group
Modifies an existing group. Presents a sub-menu with three options:

| Option | What it does | Command used |
|--------|-------------|--------------|
| 1) Change group name | Renames the group | `groupmod -n` |
| 2) Add user to group | Appends a user to the group | `usermod -aG` |
| 3) Remove user from group | Removes a user from the group | `gpasswd -d` |

- Validates the group exists before showing the sub-menu
- For rename: checks the new name is not already taken

---

### 7️⃣ Delete Group
Permanently removes a group from the system.

- Validates the group exists before proceeding
- Runs `groupdel` to remove the group

```bash
sudo groupdel <groupname>
```

---

### 8️⃣ List Groups
Displays all groups registered on the system.

- Reads directly from `/etc/group`
- Prints all group names
- No root required

```bash
cut -d: -f1 /etc/group
```

---

### 9️⃣ Disable User (Lock Account)
Locks a user account to prevent login without deleting it.

- Validates the user exists before proceeding
- Uses `usermod -L` which prepends `!` to the password hash in `/etc/shadow`
- The account remains on the system and can be re-enabled at any time

```bash
sudo usermod -L <username>
```

---

### 🔟 Enable User (Unlock Account)
Unlocks a previously locked user account.

- Validates the user exists before proceeding
- Uses `usermod -U` to remove the `!` prefix from the password hash

```bash
sudo usermod -U <username>
```

---

### 1️⃣1️⃣ Change Password
Sets a new password for any existing user.

- Validates the user exists before proceeding
- Prompts for the new password and validates it is not empty
- Sets the password non-interactively using `passwd --stdin`

```bash
echo "<pass>" | sudo passwd "<username>" --stdin
```

---

### 1️⃣2️⃣ About
Displays information about the system and the script.

- Shows the OS name (from `/etc/os-release`)
- Shows the current shell
- Shows the running user (`whoami`)

---

### 1️⃣3️⃣ Exit
Exits the script cleanly using the built-in `exit` command.

---

## ⚙️ How It Works

### Input Validation Pattern

Every function that accepts a name applies a **three-layer validation** strategy:

```
1. Empty-input guard   →  while [[ -z "$var" ]]  re-prompt
2. Existence check     →  cut + grep -w on /etc/passwd or /etc/group
3. Retry loop          →  while exists (add) or while not-found (modify/delete)
```

### Menu Flow

```
script starts
     │
     ▼
  menu()  ◄─────────────────────────────────┐
     │                                       │
     ▼                                       │
  read choice                                │
     │                                       │
     ▼                                       │
  case statement                             │
  ├── 1  → add_user()    ──── calls menu() ──┤
  ├── 2  → modify_user() ──── calls menu() ──┤
  ├── ...                                    │
  ├── 12 → about()       ──── calls menu() ──┘
  └── 13 → exit
```

### File Sources

| Data | Source file |
|------|-------------|
| User accounts | `/etc/passwd` |
| Group accounts | `/etc/group` |
| OS information | `/etc/os-release` |

---



## 📁 Project Structure

```
linux-user-manager/
│
└── user_manager.sh      # Main script — all functions and menu logic
```

---

## 🛠️ Commands Reference

| Task | Command |
|------|---------|
| Create user | `adduser` |
| Modify user | `usermod` |
| Delete user | `userdel` |
| Create group | `groupadd` |
| Modify group | `groupmod` |
| Delete group | `groupdel` |
| Add user to group | `usermod -aG` |
| Remove user from group | `gpasswd -d` |
| Lock account | `usermod -L` |
| Unlock account | `usermod -U` |
| Set password | `passwd --stdin` / `chpasswd` |

---



## 👤 Author

Made with ❤️ for learning Linux system administration through Bash scripting.

Feel free to open an issue if you find a bug or have a feature request!

---

<div align="center">

⭐ **Star this repo if you found it useful!** ⭐

</div>
