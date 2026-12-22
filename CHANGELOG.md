# Nixbit Changelog

## 1.6.5

- Use a muted gray tray arrow when the repository is up to date but its latest
  configuration isn't active, so ignoring updates doesn't leave an orange badge.

## 1.6.4

- In nh mode, save the terminal text and its retained scrollback when a command
  exits, rather than recording every progress redraw.
- Copy the whole terminal output to the clipboard with the **Copy** button that
  appears in the top right corner when hovering the output, or with
  **Copy All Output** in its context menu. This also works for the embedded Kwi
  terminal, where its scrollback is copied without trailing blank cells.

## 1.6.3

- Show **Built with local changes** for running systems built from a dirty
  flake checkout, instead of treating them like systems without a revision.
  The generations list labels the base commit as having local changes.
- Show status icons for **Updates** and **User packages** in the main window,
  like for **Status** and **Running system**, so their state doesn't depend on
  the text color alone

## 1.6.2

- Fix login autostart by removing the unsupported `--start-hidden` argument
  from new and existing autostart entries. Nixbit still respects the saved
  **Start hidden** setting ([#26](https://github.com/pbek/nixbit/issues/26)).

## 1.6.1

- Hide the "Build & Switch" button when nh is used, since a switch with nh
  already builds as your user before asking for the password

## 1.6.0

- **Packages installed with `nix profile add` can now be managed in Nixbit**
  - The new "Packages" dialog opens from the "User packages" row in the main window and the "Tools" menu
  - Each package shows its version, description, license, disk usage including dependencies,
    the flake it was installed from, and when it was installed or last updated
  - Details like the homepage, the command it provides and its store paths can be expanded,
    and packages can be filtered and sorted by name, size or last change
  - Profile entries that weren't installed from a flake, e.g. by Home Manager, are listed below
- **Updates of the packages are found and installed**
  - Nixbit compares your packages with the newest version of the flake they were installed from,
    shows the version they would be updated to, and marks packages that were only rebuilt
  - Updates are checked in the background and when the dialog is opened, and are shown in the main window
  - Update single packages, or all of them with `nix profile upgrade --all`
- **New packages can be searched in nixpkgs and installed**
  - Search all packages of nixpkgs by name or description, with results updating while you type
  - The first search evaluates nixpkgs once with progress shown, later searches start instantly
  - Install packages with `nix profile add nixpkgs#<package>` directly from the results
  - Installed packages are marked in the results, and can be removed again from the installed packages
  - Packages already installed by your system configuration, your NixOS user configuration
    or Home Manager are marked as well, with their version if it differs from nixpkgs
- **Installs, updates and removals show their progress**
  - The current step, e.g. which package is downloaded or built, is shown next to the package,
    and the full output of Nix can be shown
  - Unfree packages can be allowed for a single install or update,
    and packages that conflict with an installed one can be installed with a lower priority
  - The tray icon shows the activity while packages are changed

## 1.5.0

- **New commits can now be reviewed everywhere updates are shown**
  - Previously only the number of new commits was shown in most places
  - Click the commit count in the "Updates" row, the new "New Commits" button in the compact view,
    the "View New Commits" entry in the tray menu, the "Tools" menu and the right-click menu of the "Updates" row,
    or the notification about new commits to see them
  - The menu entries show the number of new commits, and stay available when you're up to date
  - The notification about new commits lists the newest commit messages
- **Redesigned the commits dialog, so you can decide whether to update**
  - A summary shows the number of commits, authors and changed lines
  - Commits are grouped by day and show the author, changed files and added and removed lines
  - Merge commits are marked, and the full commit message can be expanded
  - Commits can be filtered by message, author or hash
  - Each commit links to the Git forge, and all new commits can be compared at once on forges that support it
  - A context menu copies the commit hash or link
  - The system can be updated, or the commits pulled without rebuilding, directly from the dialog

## 1.4.1

- **Fixed build host selections being reset to local on startup**
  - Each rebuild mode keeps its remembered host when the selector initializes or the host list changes

## 1.4.0

- **Nixbit now checks whether the running system is built from the latest commit**
  - Previously the system was shown as up to date as soon as the repository was pulled,
    even if the new configuration was not built and activated yet
  - The configuration revision of the running system is compared with the latest fetched commit,
    and shown in a new "Running system" row in the main window
  - The tray icon shows an orange arrow when a switch is needed to activate the latest configuration
  - This needs `system.configurationRevision` to be set in your flake, see the README for an example
  - Without a revision Nixbit works as before, but shows the running system as "Not verified",
    and the tray icon uses a gray instead of a green check mark
  - The "Updates" and "Running system" rows show the short commit hash they refer to,
    and explain in a tooltip what their status means
  - Clicking a commit hash opens the commit on the Git forge
  - The tray icon tooltip shows the latest fetched commit and the commit of the running system
- **Merged the NixOS generations panel into the configuration area**
  - The running generation is shown below the running system status, which frees space for the terminal output
  - The running generation is now detected from `/run/current-system`; previously the boot default
    was shown as the current generation, which is a different one after a boot rebuild
  - If another generation boots next, e.g. after a boot rebuild, this is shown as well
- **The generations dialog shows more details about each generation**
  - The commit each generation was built from links to the Git forge
  - The NixOS and kernel version are shown below the date
  - The running generation and the boot default are marked with badges
- **Commits can now be opened on more Git forges**
  - Besides GitHub, the commits dialog and commit hashes now link to GitLab (also self-hosted),
    Codeberg, Forgejo, Gitea, Bitbucket and SourceHut
  - SSH remote URLs like `ssh://git@host:22/owner/repo.git` are supported as well
- **Added an activity indicator to the system tray icon**
  - A blue animated badge signals repository updates and running commands, including rebuilds
  - The animation stops while a command is paused or waiting for a password, with the reason shown in the tooltip
  - The usual update-status icon returns when all work has finished
- **Updated the embedded Kwi terminal's libghostty-vt dependency to 1.0.0**
  - Uses the standalone library release and its offline dependency archive instead of the Ghostty application source
  - Updated Kwi to a compatible upstream commit using the released library API

## 1.3.3

- **Added Ctrl+Shift+C to copy selected text from the embedded Kwi terminal**
  - The shortcut is also shown next to Copy in the terminal's context menu

## 1.3.2

- **Redesigned the application icon**
  - The new icon follows the KDE Breeze style, with a flat rounded square in Nix blue,
    the NixOS snowflake in the center and a green update badge
  - It is easier to recognize at small sizes, e.g. in the task manager and the application launcher
- **Redesigned the system tray icons**
  - The tray icon now shows the NixOS snowflake with a green check mark when the system is up to date,
    and an orange badge with the number of new commits when updates are available
  - When the repository status is unknown, the snowflake is shown in gray
  - The icons are drawn sharply at every panel size and are easy to see on light and dark panels

## 1.3.1

- **Fixed the `nixbit.useNh` NixOS module option having no effect**
  - The setting in `/etc/nixbit.conf` was not read, so nh was only used if it was turned on in the settings
  - When set, the option now overrides the setting, which can't be changed in the settings dialog anymore,
    like the repository URL and the notification command
  - The option is now unset (`null`) by default, so users can choose themselves unless it is set

## 1.3.0

- **The configuration area now uses two columns on wide windows**
  - Repository URL, status and updates are on the left, and hostname, rebuild mode and build host on the right,
    so more space is left for the terminal output
  - On narrow windows the two parts are stacked in a single column

## 1.2.1

- **The password notification can now show Nixbit**
  - Clicking the notification or its "Show Nixbit" button brings the Nixbit window to the front, also on Wayland
  - The notification stays until you answer the prompt and then closes by itself

## 1.2.0

- **Made password prompts in the embedded terminal more visible**
  - When a command waits for a password, e.g. nh asking for the sudo password to activate
    the new configuration, a message above the terminal asks you to type it in, and the terminal gets focus
  - If the Nixbit window is hidden or not active, a desktop notification is shown as well
- **Added pausing for nh rebuilds**
  - With nh, the Pause button is also available for switch and boot, since nh builds as your user
  - While part of the process runs as root, e.g. sudo activating the new configuration, pausing is refused with a message
- **Polished the main window and dialogs**
  - The main window shows the repository status with an icon, the number of new commits in plain words,
    and only shows the Pause and Stop buttons while a command is running
  - The settings dialog got a cleaner layout with page descriptions and help texts, which also explain
    why an option is unavailable, e.g. when nh or the embedded terminal can't be used
  - The About dialog no longer overflows, and the commits, generations and build logs dialogs got a cleaner list design
  - Commits can be opened in the browser by clicking them, and build logs by clicking them
  - Confirmation dialogs use clear button labels like "Delete" instead of "OK"
  - Boot logs are now shown with their correct type in the build logs dialog

## 1.1.0

- **Added an optional embedded terminal using [Kwi](https://blogs.kde.org/2026/11/01/introducing-kwi/)**
  - If the `org.kde.kwi.terminal` QML module is installed, commands run in an embedded Kwi terminal
    with colored output, Nix progress output and the possibility to enter passwords
  - Without Kwi, the plain text output view is used like before
  - The embedded terminal can be turned off in the General settings
  - Build logs are still stored as plain text, and search, pause, resume and kill keep working
  - The flake provides a `nixbit-kwi` package with Kwi included (`nix run github:pbek/nixbit#nixbit-kwi`)
- **Added optional support for [nh](https://github.com/nix-community/nh) in the embedded terminal**
  - If enabled in the General settings, building, switching and booting use `nh os` instead of `nixos-rebuild`
  - nh builds as your user and asks for your password in the terminal only for the activation
  - The NixOS module option `nixbit.useNh` turns nh on by default for all users

## 1.0.1

- **Improved compatibility with current KDE Frameworks and Qt releases**
  - Replaced the deprecated `KLocalizedContext` with the supported KI18n QML context setup
  - Declared the KI18n QML and libssh2 build dependencies explicitly
  - Classified the shared QML utility script as an internal resource
  - Enabled Qt's default network-information backend for resume detection
  - Embedded the application icon in the QML resources and corrected invalid theme colors
  - Removed unused-variable warnings emitted by CMake during Nix builds

## 1.0.0

- **Added configurable build notifications** (for [#25](https://github.com/pbek/nixbit/issues/25))
  - A new Notifications settings page configures a shell command to run after build, switch, and boot operations
  - The command receives a success or failure message, including the target hostname and process duration, through standard input
  - Notifications can be disabled by leaving the command empty
  - The NixOS module now provides `nixbit.notificationCommand` to manage and lock the command through `/etc/nixbit.conf`

## 0.10.0

- **Fixed privilege escalation failing for switch and boot rebuilds**
  (for [#21](https://github.com/pbek/nixbit/issues/21))
  - Nixbit now resolves a privilege escalation tool at run time instead of always calling `pkexec`
  - Prefers a setuid `pkexec` (for example the NixOS wrapper at `/run/wrappers/bin/pkexec`) so the graphical authentication dialog is used when available
  - Falls back to a setuid `sudo`, using a graphical askpass helper when present, on systems where polkit's setuid `pkexec` wrapper is not enabled
  - Prevents `pkexec must be setuid root` aborting the rebuild and prints which escalation tool is being used
  - The escalation tool is now detected up front (checking the setuid bit) so a non-setuid `pkexec` is never invoked, avoiding the red `pkexec must be setuid root` error in the log; the chosen tool is shown as a neutral status line instead
- **Hardened privileged rebuilds** (for [#22](https://github.com/pbek/nixbit/issues/22))
  - The rebuild script is no longer written to a predictable path in a world-writable directory before running as root
  - The script is now piped to the elevated shell over stdin (`<escalation> bash -s`), leaving no on-disk artifact to be raced or replaced
  - The script is base64-encoded for transport so the repository path cannot break the command, and existing hostname/build-host sanitization is preserved

## 0.9.0

- **Added "Ignore update" to the tray menu**
  - The tray context menu now includes an `Ignore update` action that mirrors the existing `Ignore commits` behavior from the updates dialog
  - The dialog button and tray action now share the same `GitManager` code path, so both trigger the same pull-only update flow

## 0.8.1

- **Fixed app startup crash** (`Kirigami.InlineMessage is not a type`)
  (for [#17](https://github.com/pbek/nixbit/issues/17))
  - Added `KF6::Kirigami` to `find_package` and `target_link_libraries` in `CMakeLists.txt`
  - Kirigami was used in QML but not declared as a CMake dependency, causing the QML engine
    to fail resolving `Kirigami.InlineMessage` at runtime

## 0.8.0

- **Fixed excessive RAM usage after rebuilds** (for [#14](https://github.com/pbek/nixbit/issues/14))
  - Full `nixos-rebuild` output is now streamed to a temporary file instead of being kept in memory
  - The terminal still keeps only a limited number of lines for display, while saved logs keep the complete output
  - Prevents large rebuild logs from causing multi-gigabyte memory usage after updates
- **Improved small-window usability** (for [#16](https://github.com/pbek/nixbit/issues/16))
  - The main configuration area now collapses automatically when the window height is limited
  - A compact header keeps status and rebuild mode visible while giving the terminal output more room
  - Configuration details can still be expanded on demand from the main window

## 0.7.2

- **Memory optimizations**: Improved memory management in ProcessManager and main interface,
  reduced log buffer from 5000 to 2000 lines (for [#14](https://github.com/pbek/nixbit/issues/14))

## 0.7.1

- **Fixed log files being truncated**
  - Saved log files now contain the complete build output
  - Previously, log files were limited to the last 5000 lines (same as UI display limit)
  - The UI terminal still shows only the last 5000 lines for performance
  - Full untruncated output is now properly saved to log files

## 0.7.0

- **Added "boot" rebuild mode** (for [#15](https://github.com/pbek/nixbit/issues/15))
  - New rebuild mode option alongside "build" and "switch"
  - Boot mode builds the configuration and sets it as the boot default without activating it immediately
  - Configuration will be applied on next system reboot
  - Requires sudo privileges (uses pkexec like switch mode)
  - Pause/resume not supported for boot mode (same as switch mode)

## 0.6.3

- **Attempted to fix memory leaks after build/switch operations**
  (for [#14](https://github.com/pbek/nixbit/issues/14))
  - Fixed memory not being released after clearing terminal output
  - Clear button now properly releases all search state and cached data
  - Optimized output highlighter to reduce memory usage during text highlighting (~40% reduction)
  - Added explicit memory release calls (`squeeze()`) in ProcessManager
  - Fixed QML property binding issue that prevented text updates after clearing
  - Memory is now properly released immediately when clicking Clear button
  - Prevents memory accumulation over multiple builds
  - Added comprehensive memory leak analysis documentation
- **Added Debug Mode with memory testing controls**
  - New "Debug" section in Settings with memory testing functionality
  - Added "Enable memory debugging controls" option to show test button in terminal area
  - Test output generator can create 100-50,000 configurable log lines with syntax highlighting

## 0.6.2

- **Fixed "Ignore commits" button triggering unwanted rebuild/switch**
  - The "Ignore commits" button in the Commits Dialog now only pulls from git without triggering a build or switch operation
  - Previously, clicking this button would automatically trigger the currently selected rebuild mode (build or switch)
  - Now the button only downloads git changes as intended, with changes applied only in the next manual build

## 0.6.1

- **Fixed search functionality scrolling issues**
  - Search now properly wraps around from bottom to top when reaching the last match
  - Fixed terminal staying locked to bottom when searching while at the bottom of output
  - Search navigation now disables auto-scroll to prevent conflicting scroll behavior
  - Terminal no longer flickers or jumps to bottom when searching during active build output
  - Search results now consistently scroll to center the match in the viewport
- **Added "Ignore commits" button to Commits Dialog**
  - New button pulls git changes to remove them from the pending commits list
  - Button is only enabled when there are commits behind and git is not busy
  - Tooltip clarifies that it downloads commits rather than ignoring them
  - Changes will be applied in the next build operation
- **Added About dialog**
  - New "About" menu item in the Tools menu
  - Displays application version, description, and links
  - Includes direct links to GitHub repository and issue tracker
  - Shows license and author information

## 0.6.0

- **Added search functionality for terminal output**
  - Press `Ctrl+F` to open search bar and find text in terminal output
  - Navigate between matches with `F3` (next) and `Shift+F3` (previous)
  - Search bar shows current match position (e.g., "3/10")
  - Use arrow keys (Up/Down) or Enter/Shift+Enter to navigate matches
  - Press `Escape` to close the search bar
  - Search automatically highlights matches and scrolls to them
  - Case-insensitive search works with both plain text and syntax-highlighted output
- **Improved terminal output scrolling behavior**
  - Terminal output no longer forces auto-scroll when users scroll up to read earlier logs
  - Added "Scroll to Bottom" button that appears when scrolled away from the bottom
  - Auto-scroll intelligently resumes only when user is near the bottom (within 50 pixels)
  - Allows reviewing earlier build output while a process is still running without interruption

## 0.5.5

- **Fixed generation refresh after "Build & Switch"**
  - Generations list now properly refreshes after completing a "Build & Switch" operation
  - Fixed issue where the generation check was using combo box value instead of actual operation mode
  - Ensures the generations dialog shows the newly created generation immediately
- **Enhanced debug mode visibility**
  - Tray icons now use different colors in debug mode for easier identification
    - Up-to-date icon: cyan/blue instead of green
    - Updates available icon: darker orange instead of bright orange
    - Unknown status icon: purple/magenta instead of gray/blue
  - Tooltip now indicates "(Debug Mode)" when running with `--debug` flag

## 0.5.4

- **Fixed log file cleanup bug**
  - Log files are now properly retained instead of being immediately deleted after creation
  - The cleanup function was incorrectly deleting the newest logs instead of the oldest ones
  - Now correctly maintains the configured number of log files (default: 10)
- **Fixed exit code handling when password prompt is cancelled**
  - When cancelling the password prompt during a "switch" operation, the process now correctly reports a non-zero exit code
  - Previously, the cleanup command would mask the failure, making cancelled operations appear successful (exit code 0)
  - Now properly preserves the pkexec exit code while still cleaning up temporary files

## 0.5.3

- **Fixed "Build & Switch" to update git repository first**
  - "Build & Switch" now pulls from the git repository before building, just like "Build System" and "Update System" do
  - Ensures all operations work with the latest code from the repository
  - Maintains consistency across all update operations

## 0.5.2

- **Fixed build success message display**
  - Build logs now show the complete "Done. The new configuration is..." message including the full Nix store path
  - Previously the path was being cut off after "Done. The new configuration is "

## 0.5.1

- **Enhanced build logs display**
  - Logs now show whether the build was done using "build" or "switch" mode
  - Added build type badge (BUILD/SWITCH) in the logs dialog for quick identification
  - Display file size for each log (formatted in B, KB, MB, or GB)
  - Log filenames now include build type for better organization
  - Legacy log files (without build type) are still supported and default to "build" mode
- **Added keyboard shortcuts for terminal output**
  - `Ctrl+C` to copy selected text
  - `Ctrl+A` to select all terminal output
  - Shortcuts are displayed in the context menu

## 0.5.0

- **Fixed critical memory issue** - Application could consume a lot of RAM and
  become unresponsive during long builds
- **Added output buffer limiting** - Terminal output now limited to last 5,000
  lines by default (configurable 500-20,000)
  - Prevents unbounded memory growth during lengthy builds
  - Older output automatically truncated with indicator
- **Rewrote syntax highlighting in C++** - Moved from JavaScript to native C++ implementation
  - Uses `QRegularExpression` with optimized and pre-compiled patterns
  - Significantly faster and more memory-efficient than JavaScript regex
  - Caching prevents re-processing of unchanged output
- **Added build log storage and management**
  - Automatically saves last 10 build logs to disk (configurable 0-100)
  - New "View Logs" button to access past build logs
  - Logs dialog shows timestamp, exit status, and quick actions
  - Open logs in system default editor with one click
  - Delete individual logs with confirmation
  - Logs stored in `~/.local/share/nixbit/logs/` directory
- **Redesigned Settings Dialog** - KDE System Settings-style interface
  - Vertical category menu with icons (General, Performance, Repository, Build Hosts)
  - Split-view layout for better organization and navigation
  - Larger dialog (900x600) for improved usability
  - Each category has its own dedicated page with clear section headers
- **Repository quick access buttons** - Added to main window
  - "Open in file manager" button opens repository folder with xdg-open
  - "Open terminal" button launches terminal in repository directory
  - Both buttons positioned next to Repository URL field for easy access
  - Support for multiple terminal emulators (konsole, gnome-terminal, xfce4-terminal, alacritty, kitty, ghostty, xterm)
- **New settings in Settings Dialog**
  - Max Terminal Lines: Configure memory usage (500-20,000 lines, default 5,000)
  - Max Stored Logs: Configure log retention (0-100 files, default 10, 0 = unlimited)
- **Added "Build & Switch" button** - New button to chain build and switch operations
  - Runs `nixos-rebuild build` first using the build host setting
  - If build succeeds, automatically runs `nixos-rebuild switch` using the switch host setting
  - If build fails, switch phase is cancelled with clear error message
  - Shows progress messages for each phase
  - Allows testing configuration with a remote build host before applying locally
- **Dynamic button labels** - Main action button now reflects the selected mode
  - Shows "Build System" when build mode is selected
  - Shows "Switch System" when switch mode is selected (was "Update System")
  - Provides clearer indication of what action will be performed

## 0.4.0

- Added detailed commit information display for available updates
  - New "View Commits" button appears when the repository is behind remote
  - Opens a dialog showing all commits available for update
  - Each commit displays:
    - Short SHA hash (7 characters, monospace font)
    - Commit author name
    - Commit message
    - Relative time (e.g., "2 hours ago", "3 days ago")
    - Full timestamp
  - Dialog includes a refresh button to check for new updates
  - Commits are sorted by time with most recent first
  - Commit hashes are clickable links when using a GitHub repository
    - Automatically detects GitHub repositories (git@github.com or https://github.com)
    - Clicking a commit hash opens the commit page in your web browser
    - Handles both SSH (git@github.com:user/repo.git) and HTTPS formats
    - Non-GitHub repositories show plain text commit hashes
- Console output now supports text selection with mouse and keyboard
  - Right-click context menu added with Copy, Select All, and Deselect options
  - Standard keyboard shortcuts (Ctrl+C) work for copying selected text
- The highlighting colors in the generations list dialog have been improved for better visibility

## 0.3.2

- The tray icon will now correctly reflect the amount of commits behind

## 0.3.1

- Moved Local Path display from main window to Settings Dialog
- Added automatic data refresh when window becomes visible
  - Checks for repository updates when window is shown or unhidden
  - Refreshes NixOS generations list when window becomes visible
- Added build result status message that shows success or failure after builds
  - Displays a green success message ("✓ Build completed successfully!") when exit code is 0
  - Displays a red error message with exit code ("✗ Build failed with exit code N") when build fails
  - Message persists until another action is taken (new build, clear output, etc.)
  - Users can manually dismiss the message using the close button
  - Correctly interprets Nix build process exit codes
- Added syntax highlighting to terminal output for better readability
  - Success messages (e.g., "Done. The new configuration is", "Process finished with exit code: 0") highlighted in green
  - Error messages (e.g., "error:", "failed", "Process finished with exit code: [1-9]") highlighted in red and bold
  - Warning messages highlighted in yellow/orange
  - Build activity messages (e.g., "building", "copying", "evaluating") highlighted in cyan
  - Process status markers (e.g., "=== Process finished ===") highlighted in magenta and bold

## 0.3.0

- Added NixOS generations display and management
  - Shows current generation number and date in main UI
  - Compact display that hides during builds to avoid clutter
  - "View All Generations" button opens a dialog with full generation history
  - "Refresh" button to manually update generation list
  - Automatically refreshes after "switch" operations (when new generation is created)
  - Generations list shows generation number, timestamp, and highlights current generation
  - Uses system profile links for reliable generation tracking
- Added comprehensive build host management system in Settings Dialog
  - Create, update, and delete build host configurations with name and address
  - Each build host entry stores a friendly name and SSH address (e.g., user@hostname)
  - Build host list displays in a scrollable view with inline editing
- Added build host selector in main UI next to Rebuild Mode selector
  - Displays "(local)" option plus all configured build hosts
  - Each rebuild mode (build/switch) independently remembers its selected build host
  - Selections persist across application restarts
  - Build host selection automatically restores when switching between modes
- Improved Settings Dialog layout
  - Increased dialog size for better readability (580x460)
  - Build host fields now properly aligned
  - Update and Remove buttons converted to icon-only ToolButtons to save space
  - Address fields expand to fill available space
- Build commands now use the selected build host based on current mode
  - Empty or "(local)" selection results in local builds
  - Named host selections use the configured address for `--build-host` parameter
- Added disk I/O monitoring to system resources display
  - Shows cumulative read/write rates for all physical disks during builds
  - Supports NVMe, SATA, SCSI, virtio, IDE, and MMC/SD block devices
  - Uses `/sys/block` for reliable disk statistics with `/proc/diskstats` fallback
  - Displays real-time I/O rates in human-readable format (B/s, KB/s, MB/s, GB/s)
- Added descriptive label below Rebuild Mode selector explaining the difference between modes
  - Dynamically shows explanation for "build" mode (tests configuration without applying changes, no sudo required)
  - Dynamically shows explanation for "switch" mode (builds and activates new configuration, requires sudo)
  - Helps users understand the purpose of each rebuild mode before executing

## 0.2.4

- The autostart setting now will set `nixbit` as exec path instead of the full
  path to the binary, to allow updates of the application without breaking
  the autostart entry (for [#6](https://github.com/pbek/nixbit/issues/6))
  - The autostart entry will be re-created on next start once

## 0.2.3

- The memory usage calculation has been improved to show correct values in the
  system resource monitoring bar and is now using `/proc/meminfo` now instead
  of the `free` command
- The page title was changed to `System Configuration`

## 0.2.2

- The color scheme of the application has been improved for better visibility
  in dark and light modes

## 0.2.1

- The issue with the UI of the old version of Nixbit showing up after an update
  has been fixed (for [#11](https://github.com/pbek/nixbit/issues/11))

## 0.2.0

- Some font sizes have been increased for better readability
- The `nixos-rebuild` command call was simplified in `build` mode
- The hostname will now be sanitized in case the user adds unsupported characters
- There now is a new `--debug` CLI argument to use the application with a different
  settings directory and in `build` mode by default
- The window size and position will now be remembered and restored on next start
- There now is a `Build Host` setting in the settings dialog to set the
  hostname to build the configuration on

## 0.1.5

- The _Pause_ button is now hidden in _Switch_ mode, because you can't sleep the
  permission-elevated process (for [#8](https://github.com/pbek/nixbit/issues/8))

## 0.1.4

- The used and available memory will now be shown correctly in the system
  resource monitoring bar (for [#9](https://github.com/pbek/nixbit/issues/9))
- Fix pausing of upgrade process in build mode (for [#8](https://github.com/pbek/nixbit/issues/8))

## 0.1.3

- There now is a checkbox to allow creating or removing an autostart desktop entry
  (for [#6](https://github.com/pbek/nixbit/issues/6))
  - The autostart entry can now be forced to be created with the external config file `/etc/nixbit.conf`
  - There also is a new nix module option `services.nixbit.forceAutostart` for this
- Fix warnings caused by the app icon SVG file (for [#2](https://github.com/pbek/nixbit/issues/2))
- Adapt the window title a bit to show version number at the end
- Wait for network availability after system resume before checking for updates,
  with a 10-second timeout to prevent failures when network is not immediately present
  (for [#7](https://github.com/pbek/nixbit/issues/7))
- A pause/resume button to allow pausing and resuming the running system update
  process was added (for [#8](https://github.com/pbek/nixbit/issues/8))
- Add real-time system resource monitoring (CPU, RAM, network transfer, system load)
  during NixOS updates (for [#9](https://github.com/pbek/nixbit/issues/9))
  - System stats are displayed in a horizontal bar
  - Monitoring automatically starts when an update process begins and stops when it completes
- Some settings were moved to a separate settings dialog to declutter the main window
  (for [#9](https://github.com/pbek/nixbit/issues/9))

## 0.1.2

- When you change the repository URL, the existing repository will be removed
  and re-cloned after a confirmation to avoid issues with mismatched repositories
  (for [#3](https://github.com/pbek/nixbit/issues/3))
- Don't allow the repository URL to be changed, if it was overwritten by the
  external config file (for [#5](https://github.com/pbek/nixbit/issues/5))

## 0.1.1

- The repository url can now be overwritten with an external config file `/etc/nixbit.conf`
  (for [#5](https://github.com/pbek/nixbit/issues/5))
  - This can be done by a nix module or other system configuration management tools
- The repository path will now always be the same and does not depend on the git repository name

## 0.1.0

- Initial release of Nixbit
- NixOS system update functionality
- User interface built with Qt/QML
- Setup of development environment with Nix flakes and devenv
- Terminal output panel for monitoring commands
- Tray icon support
- Automatic fetching of Git repository updates
- Settings for repository URL, hostname, fetch interval and hiding to tray
