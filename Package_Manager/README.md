# Session-67 | Package Management in Linux

```bash
# Check How many package are install in the machine.
$ sudo dpkg -l | wc -l

# Check if the specific package are install are not
$ sudo dpkg -l rsync

# Check how many file are there for a package
$ sudo dpkg -S rsync

# If there is any file or package manager we can check that what is file is working for
$ sudo dpkg -S /usr/share/doc/rsync

# Check How many file are placed because of that package
$ sudo dpkg -L rsync

# The location where the file is install if we install package manager
$ cd /var/cache/apt/archives

# To clean up the Package Manager
$ sudo apt-get clean

# Remove a Package
$ sudo apt-get remove apache2

# Remove a Package with the configuration File
$ sudo apt-get purse apache2

```

## What are package Managers?

- _Package Manager_
  - Tool to install, update, remove software
- _Handles Dependencies_
  - Automatically
- _Packages_
  - Pre Compiled Software with Metadata

1. Different Distro, different managers: DNF (CentOS|RHEL), APT (Debian|Ubuntu)
2. Safer than manual compilation - Tested, Verified Packages
3. Central repositories store thousands of packages.
