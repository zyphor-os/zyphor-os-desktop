const releaseNotes = {
    distro: "Zyphor OS Ada Lovelace LTS Reforged",
    version: "2.2.1-ada-lovelace-lts-u83",
    date: "Updated On: December 21, 2026 @ 10:08 AM",

    sections: [
        {
            "title": "Packages Promoted from Testing",
            "items": [
                "`zywelcome` has been promoted from testing to stable. It provides the initial welcome popup displayed during the first boot of Zyphor OS, helping users get started with the system.",
                "`zyphor-sidepane-xfce` has been promoted from testing to stable. This XFCE-specific package configures GTK 3.0 bookmarks in Thunar, providing convenient sidebar shortcuts to Downloads, Documents, Music, Pictures, Templates, and Videos.",
                "To install the welcome application, run `sudo zy pkg install zywelcome`.",
                "To install the Thunar sidebar shortcuts for XFCE, run `sudo zy pkg install zyphor-sidepane-xfce`.",
                "`zyphor-desktop-environment` has been promoted from testing to updates for XFCE desktop environments. This package improves the desktop environment integration and configuration.",
                "To receive the desktop environment update, run `sudo zy system upgrade` or click the **System Upgrade** button in the Zyphor Command Center.",
                "These promotions reflect our ongoing commitment to package testing, validation, and maintenance before delivering updates to users."
            ]
        },
        {
            "title": "Updates Now Arrive in Separate Channels",
            "items": [
                "The Zyphor repository is now split into channels, so important updates, security fixes and applications each have their own dedicated source instead of being mixed together",
                "The main `ada-lovelace` channel stays the stable default, so nothing changes for you unless you choose to follow another channel",
                "Every channel is individually signed and verified, so your system can trust each one on its own",
                "All channels draw from the same package pool, which keeps the repository lean and consistent"
            ]
        },
        {
            "title": "Choose What You Receive",
            "items": [
                "`ada-lovelace-updates` delivers important updates between stable releases",
                "`ada-lovelace-security` delivers security fixes on their own, so you can stay protected without taking other changes",
                "`ada-lovelace-apps` carries stable applications, separate from the base system",
                "`ada-lovelace-apps-updates` carries application updates as they become available",
                "`ada-lovelace-apps-security` carries security fixes for applications only"
            ]
        },
        {
            "title": "Safer, Easier Repository Publishing",
            "items": [
                "Building a channel is now a single optional step: press Enter for stable, or pick the channel you want",
                "Each channel gets its own package index, release file and signatures, so one channel can be refreshed without touching the others",
                "Unknown channel names are rejected before anything is built, which prevents mistakes",
                "Existing stable repositories keep working exactly as before"
            ]
        },
        {
            "title": "Availability",
            "items": [
                "Existing users get the new channels with the next system upgrade",
                "Included by default on new ISO releases"
            ]
        },
        {
            "title": "A Safer, Smarter Terminal",
            "items": [
                "The Zyphor Bash setup has been rebuilt with a round of security fixes, so installing or updating it can no longer be abused to change files you don't own",
                "Root terminals no longer load personal ble.sh files from a regular user's home folder, so a shell started with `su` or `sudo -E` stays safe",
                "The prompt now shows `user@host` in red when you're running as root, so you always know when you have full control",
                "The startup banner appears once per terminal instead of in every nested shell, and you can turn it off with `touch ~/.config/zyphor/no-banner`",
                "The banner also respects `NO_COLOR`, and it no longer leaks system variables into your session",
                "Shared history across terminals now works with modern Bash, and `!!` expansions are shown for you to review before they run",
                "Your own ble.sh settings in `~/.blerc` or `~/.config/blesh/init.sh` always win over the Zyphor defaults, and upgrades no longer overwrite config files you've edited",
                "Included by default on new ISO releases, and existing users get it with the next system upgrade"
            ]
        },
        {
            "title": "Install .deb Packages With a Double-Click",
            "items": [
                "Downloaded a `.deb` file? Just double-click it and Zyphor OS handles the rest, no terminal and no `dpkg -i` needed",
                "A confirmation dialog shows the package name, version, architecture and description before anything is installed, and tells you if it will replace an existing version or reinstall the same one",
                "Installation runs through `apt`, so missing dependencies are resolved and installed automatically",
                "Admin access is requested through a graphical password prompt, and nothing runs as root until you approve it",
                "You get a notification when it finishes, or a clear error message with the last lines of the log if something goes wrong",
                "Optional install (sudo zy pkg install zyphor-debian-handler) for existing users but included by default on new ISO releases"
            ]
        },
        {
            "title": "Clean and Reversible Pentest Setup",
            "items": [
                "Done testing? Run `sudo zy setup pentest undo` to remove every pentest tool in one step, no matter which targets you installed (recon, web, wireless, passwords, sniffing, forensics, or exploitation)",
                "You're shown exactly which packages will be removed and asked to confirm before anything is deleted; add `-y` to skip the prompt",
                "Unused dependencies are cleaned up afterward, and your user is removed from the `wireshark` group, returning your system to its original state"
            ]
        },
        {
            "title": "Clean and Reversible Setup",
            "items": [
                "Changed your mind? Run `sudo zy setup wine undo` to remove Wine, its related packages, and Zyphor Windows Handler in one step",
                "Your Windows apps and saves are safe by default; you're asked before `~/.wine` and `~/.local/share/zywin` are deleted, so nothing is removed by accident",
                "Optionally disable the 32-bit (i386) architecture afterward to return your system to its original state"
            ]
        },
        {
            "title": "Seamless Windows App Integration",
            "items": [
                "No need for terminal setup, complicated Wine configuration, or environment variables; simply double-click a supported file to install or run",
                "Getting started is as easy as running `sudo zy system upgrade` followed by `sudo zy setup wine` to enable the feature",
                "Integration includes MIME-type associations, making your Windows apps feel right at home in the desktop environment"
            ]
        },
        {
            "title": "Cleaner Command Prompt",
            "items": [
                "Removed the exit status notification that appeared after a command failed, so your terminal stays clean and uncluttered",
                "This is part of the default ble.sh configuration included with the Bash setup, so no action is needed on your part",
                "If you already have your own ~/.blerc file, it overrides the default, so you can copy /etc/zyphor/blerc to your local ~/.blerc to get the update",
                "If you prefer to see the failure notice again, set bleopt exec_errexit_mark to your preferred mark in your ~/.blerc"
            ]
        },
        {
            "title": "Smarter Command History",
            "items": [
                "Added Kali-style gray suggestions that finish your command as you type, based on your command history. Press the right arrow key to accept",
                "Suggestions are powered by ble.sh, which is now included as a separate package (zyphor-blesh) and installed automatically with the Bash configuration",
                "Commands are now saved to your history immediately, so every open terminal shares the same history and nothing is lost if a terminal closes unexpectedly",
                "The history now remembers up to 50,000 commands, and duplicate entries and commands starting with a space are skipped",
                "If ble.sh is not available, typing the start of a command and pressing the up or down arrow still searches your history by prefix",
                "If fzf is installed, Ctrl+R opens a fuzzy search of your command history",
                "Tab completion is now case-insensitive and shows all matches at once when there is more than one",
                "Added default suggestion and syntax highlighting colors, which you can override by creating your own ~/.blerc file"
            ]
        },
        {
            "title": "Cleaner Terminal Banner",
            "items": [
                "The terminal welcome banner is now minimal and clean, showing only the OS name and the most useful commands",
                "Removed the build time from the banner, so the output is shorter and easier to read",
                "The banner now shows only in interactive terminals, so scripts, SSH commands and piped output are no longer cluttered with it",
                "If figlet and lolcat are installed, the OS name is shown in a colorful style; otherwise a simple colored text is used as a fallback",
                "The OS name is read from your system's release information, so it always matches the installed version",
                "Added quick command hints for updating the system with sudo zyphor system upgrade, plus the shorter sudo zy system upgrade alternative",
                "Added a hint for sudo zy system clean, so you can easily clean and optimize your system right from the banner"
            ]
        },
        {
            "title": "Smarter System Cleanup",
            "items": [
                "The zyphor system clean command now does a much more thorough cleanup: it removes package caches, unused packages, leftover configuration files, old rotated logs, and stale temporary files",
                "The system journal is trimmed to the last 7 days, which can free up gigabytes on systems that have been running for a long time",
                "Added a --dry-run option to system clean, so you can preview what would be removed before anything is changed",
                "Added a --deep option to system clean, which also empties your Trash and removes unused Flatpak runtimes",
                "Thumbnail cleanup now targets your own user account correctly, even when the command is run with sudo",
                "After cleaning, Zyphor shows how much disk space was freed in easy-to-read units like MB and GB",
                "The system clean command and its options are listed in the zyphor help screen and in the Zyphor CLI documentation"
            ]
        },
        {
            "title": "Package Install Works From the Command Center",
            "items": [
                "Installing a package or app from the Zyphor Command Center no longer gets stuck on a menu that cannot be answered, so apps that are not in the Zyphor repository now install without freezing",
                "Apps that are not in the Zyphor repository are installed with apt by default, so you only need to type the app name",
                "Added Install via Snap and Install via Flatpak pages to the Packages section, so you can install directly from the Snap store or Flathub",
                "Apps that are listed in the Zyphor repository still install the way the repository specifies, whichever page you use"
            ]
        },
        {
            "title": "Zyphor CLI Help, Available Offline",
            "items": [
                "The Zyphor CLI documentation is now built into the Zyphor Command Center's offline mode, so you can look up any zyphor command without an internet connection",
                "Added a button on this What's New page that takes you straight to the Zyphor CLI documentation, so you no longer have to find it at the bottom of the sidebar"
            ]
        },
        {
            "title": "Git Branch in Terminal Prompt",
            "items": [
                "Added a git branch indicator to the default bash prompt, so the current branch name is shown right after the working directory whenever you are inside a git repository",
                "A '*' appears after the branch name when the repository has uncommitted changes, so you can tell at a glance whether your working tree is clean",
                "On a detached HEAD, the prompt shows the short commit hash instead of a branch name",
                "The branch is shown in yellow when the terminal supports colors, and in plain text otherwise, so the prompt works in both modes",
                "Nothing extra is shown outside a git repository, so the prompt stays clean in all other folders"
            ]
        },
        {
            "title": "Windows/Super Key Opens Whisker Menu",
            "items": [
                "Configured the Windows/Super key to trigger the XFCE Whisker Menu, providing a familiar Start Menu experience similar to Windows",
                "Improved keyboard navigation by allowing users to access the application menu directly using the Windows/Super key"
            ]
        },
        {
            "title": "Redesigned Zyphor Command Center",
            "items": [
                "Introduced a completely redesigned Zyphor Command Center with a modern dark look",
                "Added a new sidebar with the Zyphor logo, grouped sections (Account, System, Doctor, Packages), and a highlighted current page",
                "Every page now has a clear title and a short description of what it does",
                "Added a terminal-style output panel with easier-to-read text and a Clear button",
                "Added a progress animation while System Upgrade, System Clean, Doctor, and Package tasks are running",
                "Added clear ✔ Finished and ✖ Failed messages at the end of every task, so you always know how it went",
                "Task buttons are now disabled while a task is running to prevent starting the same task twice",
                "Pressing Enter in the Search, Install, and Uninstall boxes now starts the action",
                "Colored terminal codes are no longer shown as unreadable symbols in the output panel",
                "Command Center now opens faster, and each page loads only when you open it",
                "The Packages/Apps list now loads automatically the first time you open it",
                "User Management now starts its local service only when you open it",
                "If a page fails to open, an error message is shown instead of closing the whole app"
            ]
        },
        {
            "title": "Security & Reliability",
            "items": [
                "Improved the safety of the Search, Install, and Uninstall package boxes so typed text can no longer be run as system commands",
                "Package names that begin with a dash are now rejected as invalid input",
                "Improved how long task output is displayed, so lines no longer break in the wrong places"
            ]
        },
        {
            "title": "GRUB OS Probing",
            "items": [
                "Automatically enables GRUB OS probing to detect other operating systems during boot",
                "Automatically regenerates the GRUB configuration after enabling OS probing"
            ]
        }
    ]
};