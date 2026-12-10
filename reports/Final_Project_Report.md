# Operating Systems Project

## Linux System Administration, Automation, and Development Environment

**Course:** CSE233 – Operating Systems  
**University:** King Salman International University  
**Faculty:** Computer Science and Engineering  
**Team size:** 2 students

| Team member | Student ID |
|---|---|
| Ahmed Walid Sakr | 224101655 |
| Shehab Mahmoud Shokr | 224101660 |

**Submission date:** 14/12/2026

---

# 1. Project Overview

This project demonstrates practical Linux system administration, Bash automation, programming environment configuration, and version control using Git and GitHub.

The implementation uses Ubuntu Linux running inside Oracle VirtualBox.

# 2. Development Environment

| Component | Version |
|---|---|
| Operating system | Ubuntu 26.04.1 LTS |
| Kernel | Linux 7.0.0-34-generic |
| Architecture | x86_64 |
| Git | 2.53.0 |
| GCC | 15.2.0 |
| G++ | 15.2.0 |
| Python | 3.14.4 |
| Java | OpenJDK 25.0.5.1 |
| Bash | 5.3.9 |

# 3. Project Directory Structure

```text
OS_Project/
├── scripts/
│   ├── 01_file_management.sh
│   ├── 02_text_processing.sh
│   ├── 03_permissions_users.sh
│   ├── 04_system_report.sh
│   ├── 05_backup_restore.sh
│   └── 06_os_manager.sh
├── programs/
│   ├── python/main.py
│   ├── c/main.c
│   ├── cpp/main.cpp
│   ├── java/Main.java
│   └── bash/main.sh
├── test_data/
├── reports/
├── evidence/
├── build/
├── .gitignore
└── collaboration_demo.txt
# 4. Subproject 1: Linux Command-Line Management and Automation

## 4.1 Directory and File Management
File: scripts/01_file_management.sh

Demonstrates:
- Creating directories using mkdir.
- Absolute and relative paths.
- Creating sample files.
- Copying files using cp.
- Moving and renaming files using mv.
- Safe deletion using rm.
- Handling existing files and directories.
- Displaying directory structures using find.

## 4.2 Searching and Text Processing
File: scripts/02_text_processing.sh

Demonstrates:
- find for searching files.
- grep for searching text.
- head and tail for inspecting files.
- sort and uniq for sorting and counting duplicates.
- wc for counting lines, words and bytes.
- Pipes for combining commands.
- tee for saving command output.

Verified sample results:
- Log files: 2.
- Files containing errors: 2.
- Error lines: 4.
- Total log lines: 15.
- Total words: 88.

Report: reports/text_processing_report.txt

## 4.3 Permissions and User/Group Management
File: scripts/03_permissions_users.sh

Demonstrates:
- chmod numeric permissions: 600, 640 and 750.
- Symbolic permissions: g+w and g-w.
- User information using whoami and id.
- Group information using groups and getent.
- Temporary user and group creation.
- Additional group membership using usermod.
- Safe removal of temporary accounts.

## 4.4 System Information Report
File: scripts/04_system_report.sh

Collects:
- Current username using whoami.
- Date and time using date.
- Hostname using hostname.
- Working directory using pwd.
- Disk usage using df.
- Memory usage using free.
- Running processes using ps.

Report: reports/system_report.txt

## 4.5 Automated Backup and Restoration
File: scripts/05_backup_restore.sh

Demonstrates:
- Creating sample source data.
- Date-based backup filenames.
- Compressed archives using tar.
- Backup archive verification.
- Restoration of selected files.
- File comparison using cmp.
- Missing source directory handling.

Backup directory: test_data/backups/

## 4.6 Advanced Bash System Manager
File: scripts/06_os_manager.sh

Provides an interactive menu combining the five previous automation scripts.

Features:
- Variables and functions.
- User input.
- Conditions and loops.
- Positional arguments.
- Exit-status checking.
- Safe deletion.
- Report listing.
- --help and --all arguments.

# 5. Subproject 2: Programming Environment

Five programs were implemented and executed from the Ubuntu terminal.

| Language | Source file | Execution method |
|---|---|---|
| Python | programs/python/main.py | python3 |
| C | programs/c/main.c | gcc |
| C++ | programs/cpp/main.cpp | g++ |
| Java | programs/java/Main.java | javac and java |
| Bash | programs/bash/main.sh | bash |

All five programs successfully calculated 12 + 8 = 20.

## Compilation and Execution

Python: python3 programs/python/main.py

C: gcc programs/c/main.c -o build/c/main

C++: g++ programs/cpp/main.cpp -o build/cpp/main

Java: javac -d build/java programs/java/Main.java

Bash: ./programs/bash/main.sh

## Interpreted and Compiled Languages

Python and Bash use interpreters.

C and C++ are compiled into executable machine code.

Java is compiled into bytecode and executed using the Java Virtual Machine.

# 6. Git and GitHub

Repository:
https://github.com/borasorus/CSE233-Operating-Systems-Project

Git was used for local version control and GitHub for remote collaboration.

Demonstrated operations:
- git init
- git status
- git add
- git commit
- git log
- git diff
- git push
- git pull
- git clone
- Branch creation
- Branch merging
- Merge conflict resolution

## Collaboration

Two students collaborated using separate branches.

| Commit | Description |
|---|---|
| 959e577 | Initial project commit |
| 5da9b00 | Collaboration baseline |
| 2344276 | Shehab collaboration contribution |
| 17102c5 | Ahmed collaboration contribution |
| 4834994 | Merge Shehab feature |
| cc54dc3 | Resolve merge conflict |

## Merge Conflict Resolution

Both students independently modified the same line in collaboration_demo.txt.

Git detected a content conflict during merging.

The conflict was manually resolved by preserving both contributions.

Final content:
Operating Systems Project Collaboration
Ahmed's contribution
Shehab's contribution

The resolved file was committed and pushed to GitHub.

Conflict-resolution commit: cc54dc3.

Team member name corrections were committed in b6ca6f6.

The final working tree was verified as clean.

# 7. Testing and Verification

| Test | Result |
|---|---|
| Six Bash script syntax checks | Passed |
| File management | Passed |
| Text processing | Passed |
| Permissions and user management | Passed |
| System information report | Passed |
| Backup and restoration | Passed |
| Interactive menu | Passed |
| Five programming examples | Passed |
| Git push and remote verification | Passed |
| Branching and merging | Passed |
| Merge conflict resolution | Passed |

# 8. Screenshots and Evidence

The project execution screenshots are stored in the `evidence/` directory
and uploaded to the project's GitHub repository.

| Evidence file | Description |
|---|---|
| 01_project_directory_structure.png | Project directory structure |
| 02_bash_syntax_audit.png | Bash syntax verification |
| 03_file_management.png | Directory and file management |
| 04_text_processing.png | Searching and text processing |
| 05_permissions_and_access_checks.png | File permissions and access checks |
| 06_user_and_group_management.png | User and group administration |
| 07_system_information_report.png | System information report |
| 08_backup_and_restore.png | Backup and restoration |
| 09_linux_system_manager_menu.png | Interactive system manager menu |
| 10_manager_view_project_reports.png | Viewing project reports |
| 11_manager_safe_cleanup.png | Safe cleanup operation |
| 12_manager_input_validation_and_exit.png | Input validation and menu exit |
| 13_five_programming_languages.png | Execution of the five programming examples |
| 14_git_branches_and_commit_history.png | Git branches and commit history |
| 15_final_clean_git_status.png | Final clean Git status |

The `evidence/README.md` file provides an index of the submitted evidence.

# 9. AI-Use Declaration

Did the team use an AI tool? Yes.

AI tool: ChatGPT.

Did an AI tool generate code or project content? Yes.

AI contribution:
- Initial Bash script drafts.
- Initial programming examples.
- Explanations of Linux commands and programming concepts.
- Debugging and troubleshooting assistance.
- Git and GitHub workflow guidance.
- Documentation preparation.

The students are responsible for reviewing, understanding, testing and modifying all submitted material.

Both students must verify their understanding and accurately report their individual contributions before signing the declaration.

# 10. Conclusion

The project demonstrates practical Linux system administration, Bash automation, programming in five languages, and collaborative development using Git and GitHub.

The implementation was developed and tested using Ubuntu Linux inside Oracle VirtualBox.

Both students are responsible for the submitted implementation and must be able to explain and reproduce the demonstrated operations.
