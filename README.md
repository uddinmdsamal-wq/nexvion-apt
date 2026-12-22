**🚀 Install Nexvion on Termux**

One-Command Installation

Step 1: Open your Termux application.

Step 2: Copy the following command and run it in your Termux shell:

curl -fsSL https://uddinmdsamal-wq.github.io/nexvion-apt/install.sh | bash

Step 3: Wait for the installation process to complete.

The installer automatically:

- Checks device architecture.
- Downloads the Nexvion public GPG key.
- Configures the Nexvion APT repository.
- Updates package lists.
- Installs Nexvion.

Verify Installation:

nex --version

Note: Currently supports Termux on "aarch64" architecture.



🚀 NEXVION

BUILD. MANAGE. INNOVATE.

An Independent Software & Package Management Ecosystem

Founded and Created by: Muhammad Muhammad Sayidul Mursalin
Date of Birth: 16 March 2012
Project: Nexvion
Official Repository: https://github.com/uddinmdsamal-wq/Nexvion/
APT Repository: https://github.com/uddinmdsamal-wq/nexvion-apt
Official APT URL: https://uddinmdsamal-wq.github.io/nexvion-apt/

---

1. The Nexvion Release Journey

Nexvion's development has progressed through multiple release attempts, engineering challenges, and improvements.

Three important milestones define its early development.

v1.0.0 — First Successful Public Release

21 December 2026

Nexvion successfully published its first public APT repository.

The milestone included:

- Native C++ executable.
- Debian package creation.
- GPG signing infrastructure.
- Public archive key distribution.
- APT repository configuration.
- GitHub Pages deployment.
- Successful remote installation through Termux.

This established the foundation of the Nexvion package ecosystem.

v1.1.0 — Failed Release Attempt

The v1.1.0 multi-architecture release attempt encountered problems during the release workflow.

The attempt exposed weaknesses in the build and distribution process, particularly around architecture-specific package handling and release consistency.

Rather than treating an incomplete release as successful, the development process was restarted.

The existing v1.0.0 release, source code, repository configuration, and private signing key were preserved.

v1.1.1 — Rebuilt Multi-Architecture Release

23 December 2026

v1.1.1 represents a renewed engineering effort following the failed v1.1.0 attempt.

Four architecture-specific builds completed successfully:

Architecture| Build
aarch64| Successful
arm| Successful
i686| Successful
x86_64| Successful

The four Debian packages were downloaded, placed in the repository pool, and their package metadata was verified.

Architecture-specific "Packages" and "Packages.gz" indexes were generated.

The new Release metadata was also prepared.

Important: Full installation testing across all four architectures remains a separate validation milestone.

---

2. About the Founder

Muhammad Muhammad Sayidul Mursalin

Date of Birth: 16 March 2012

Mursalin is an independent young software developer and the founder of Nexvion.

His interests include:

- Computer Science
- Programming
- C and C++
- Python
- Linux and Android systems
- Package management
- Artificial Intelligence
- Machine Learning
- Software architecture
- Technology infrastructure

Nexvion began as an effort to understand how software systems work internally and how independent software infrastructure can be developed.

The project reflects a practical engineering philosophy:

Learn → Understand → Build → Test → Deploy → Improve

The objective is not simply to write programs, but to understand the systems that allow software to be built, distributed, installed, and maintained.

---

3. What Is Nexvion?

Nexvion is an independent software-development project focused on building a native package manager and an extensible software ecosystem.

Its initial development combines several technologies:

1. Native C++ application development.
2. Python package management.
3. Debian package distribution.
4. APT repository infrastructure.
5. GPG-based repository authentication.
6. Python-based package-server functionality.

The long-term objective is to develop these components into a more capable and maintainable ecosystem.

Nexvion currently targets Termux on Android.

---

4. Multi-Architecture Support

One of the major goals of v1.1.1 is expanding beyond the original aarch64-only package.

The release workflow supports four Termux architecture identifiers.

Architecture| NDK target
aarch64| aarch64-linux-android
arm| armv7a-linux-androideabi
x86_64| x86_64-linux-android
i686| i686-linux-android

Each architecture receives its own native executable and Debian package.

The package filenames follow this structure:

nexvion_1.1.1_aarch64.deb
nexvion_1.1.1_arm.deb
nexvion_1.1.1_i686.deb
nexvion_1.1.1_x86_64.deb

The objective is to provide architecture-aware package distribution rather than relying on a single device-specific executable.

Compatibility claims are subject to actual installation and runtime testing on representative devices or environments.

---

5. Native C++ Package Manager

Nexvion's main command-line application is developed in C++.

Its command interface includes:

nex
nex --version
nex install -py package_name
nex uninstall -py package_name

The initial functionality includes:

- Displaying application information.
- Reporting the installed version.
- Python package installation operations.
- Package archive downloading.
- Package extraction.
- Package metadata registration.
- Local package removal.

The native executable is distributed using Debian packages.

---

6. Python Package Ecosystem

Nexvion also explores an independent Python package-distribution workflow.

A package may contain:

package_name/
├── main.py
├── __init__.py
├── records.json
└── verify.code

The package workflow includes downloading ZIP archives, extracting package contents, and registering package information.

This component is intended to develop alongside the native C++ package manager.

Package validation and cryptographic authenticity are separate security requirements and remain areas for further improvement.

---

7. Python Package Server

A separate server-side component uses Python and Flask.

Its initial responsibilities include:

- Server health reporting.
- Package archive delivery.
- Package directory lookup.
- ZIP archive generation.
- Supporting the C++ package-download workflow.

The package server and public APT repository are separate components.

Private deployment configuration, credentials, and administrative interfaces are intentionally excluded from this public documentation.

---

8. APT Repository Infrastructure

Nexvion maintains an independent public APT repository hosted through GitHub Pages.

Official repository:

https://uddinmdsamal-wq.github.io/nexvion-apt/

The repository separates distribution metadata from Debian package archives.

Its structure includes:

repository/
├── dists/
│   └── stable/
│       ├── InRelease
│       ├── Release
│       ├── Release.gpg
│       └── main/
│           ├── binary-aarch64/
│           │   ├── Packages
│           │   └── Packages.gz
│           ├── binary-arm/
│           │   ├── Packages
│           │   └── Packages.gz
│           ├── binary-i686/
│           │   ├── Packages
│           │   └── Packages.gz
│           └── binary-x86_64/
│               ├── Packages
│               └── Packages.gz
│
├── pool/
│   └── n/
│       └── nexvion/
│           ├── nexvion_1.1.1_aarch64.deb
│           ├── nexvion_1.1.1_arm.deb
│           ├── nexvion_1.1.1_i686.deb
│           └── nexvion_1.1.1_x86_64.deb
│
├── install.sh
└── nexvion-archive-keyring.gpg

The repository uses:

- Debian package archives.
- Architecture-specific package indexes.
- Compressed package indexes.
- Release metadata.
- SHA256 checksums.
- GPG repository signatures.

---

9. GPG Security and Repository Integrity

Repository authentication is a fundamental part of Nexvion's distribution infrastructure.

The repository uses a dedicated GPG signing key.

The public archive key is distributed separately:

nexvion-archive-keyring.gpg

The private signing key is not published.

APT repository configuration uses a scoped "signed-by" option so that the repository's signing key is associated with its specific source.

The Release metadata includes SHA256 checksums for package-index files.

The repository uses two signature formats:

InRelease
Release.gpg

A new Release must be signed again whenever its contents change.

The private key must remain protected and backed up securely.

Security distinction: Repository signing authenticates signed repository metadata. It does not independently guarantee that every package is bug-free or safe. Continued source auditing, package validation, and security testing remain necessary.

---

10. Installation

Nexvion provides a Termux installation script.

The intended one-command installation workflow is:

curl -fsSL https://uddinmdsamal-wq.github.io/nexvion-apt/install.sh -o install.sh && bash install.sh

The installer is designed to:

1. Detect the Termux architecture.
2. Check the required dependency.
3. Download the public GPG archive key.
4. Configure the APT repository.
5. Update package indexes.
6. Install Nexvion.
7. Verify the installed executable.

The supported architecture identifiers are:

aarch64
arm
i686
x86_64

The installation workflow must be tested independently on each supported architecture before full compatibility is declared.

Verify Installation

nex --version

---

11. The v1.1.1 Engineering Improvements

Compared with the initial v1.0.0 release, v1.1.1 focuses on improving the distribution and build infrastructure.

Major improvements include:

- Four-architecture build workflow.
- Architecture-specific Debian packages.
- Updated package version metadata.
- Separate package indexes for each architecture.
- Updated repository Release metadata.
- Improved installer architecture detection.
- Better installer error handling.
- Keyring download validation.
- Installation verification.
- More comprehensive technical documentation.

The objective is to make the release process more consistent, repeatable, and maintainable.

These improvements do not mean every planned feature is complete. Further validation and security work remain necessary.

---

12. Development and Release Workflow

The intended release pipeline follows this sequence:

Source Code
    ↓
Version Configuration
    ↓
Multi-Architecture Compilation
    ↓
Executable Verification
    ↓
Debian Package Creation
    ↓
Package Metadata Verification
    ↓
Repository Pool Preparation
    ↓
Packages Generation
    ↓
Packages.gz Generation
    ↓
Release Generation
    ↓
GPG Signing
    ↓
Repository Publication
    ↓
Installation Testing
    ↓
Final Release Validation

Each stage must be verified before the next release is considered complete.

The v1.1.0 experience reinforced the importance of preserving working releases and validating every stage of the publication pipeline.

---

13. Limitations and Future Development

Nexvion is an evolving project, not a finished enterprise-grade package ecosystem.

Future engineering work may include:

- Advanced dependency resolution.
- Package upgrade management.
- Automated repository publication.
- Reproducible builds.
- Improved package authenticity verification.
- Signing-key rotation and revocation.
- Package-server authentication.
- Stronger archive extraction security.
- Better error handling.
- Automated integration testing.
- More comprehensive package metadata.
- Additional platform support.
- Developer-oriented utilities.

These are development objectives, not claims that all features are already implemented.

---

14. Long-Term Vision

The long-term vision is to develop Nexvion into a broader independent technology ecosystem.

Potential areas include:

- Native software infrastructure.
- Package management.
- Software distribution.
- Python development tools.
- Repository services.
- System utilities.
- Developer tooling.
- AI-related software tools.

The project will continue to evolve through implementation, testing, documentation, and security improvements.

The guiding principles remain:

Build Independently. Understand Deeply. Distribute Responsibly. Improve Continuously.

---

15. Official Project Statement

Nexvion is an independent software-development initiative founded and created by Muhammad Muhammad Sayidul Mursalin.

Its first public APT release, v1.0.0, was successfully published on 21 December 2026.

The v1.1.0 release attempt encountered difficulties, leading to a renewed multi-architecture development effort.

On 23 December 2026, the v1.1.1 build process successfully produced four architecture-specific Debian packages, followed by package metadata verification and repository-index preparation.

The project represents an ongoing engineering journey focused on learning, building, testing, and improving independent software infrastructure.

Its future success will depend on technical reliability, security, documentation, and continued validation.

---

NEXVION

BUILD. MANAGE. INNOVATE.

Founded and Created by Muhammad Muhammad Sayidul Mursalin

Born: 16 March 2012

First Public APT Release: v1.0.0
Latest Development Release: v1.1.1

Official APT Repository:
https://uddinmdsamal-wq.github.io/nexvion-apt/

GitHub Source Repository:
https://github.com/uddinmdsamal-wq/Nexvion/

GitHub APT Repository:
https://github.com/uddinmdsamal-wq/nexvion-apt

An independent beginning. A growing ecosystem. A long-term engineering vision.