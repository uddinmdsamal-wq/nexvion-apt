# 🚀 NEXVION
### OFFICIAL COMMAND & SYNTAX DOCUMENTATION

<p align="center">
  <strong>BUILD • MANAGE • INNOVATE</strong><br>
  Complete Nexvion Documentation
</p>

<p align="center">
  <img src="https://img.shields.io/badge/NEXVION-1.8.2-00C8FF?style=for-the-badge">
  <img src="https://img.shields.io/badge/PLATFORM-ANDROID%20%7C%20TERMUX-00C853?style=for-the-badge">
  <img src="https://img.shields.io/badge/ARCHITECTURE-MULTI--ARCH-8A2BE2?style=for-the-badge">
</p>

---

## 📑 CONTENTS

| No. | Category | Description |
|:---:|---|---|
| 01 | CLI | Nexvion command interface |
| 02 | Version | Version information |
| 03 | Search | Package searching |
| 04 | Installation | Package installation |
| 05 | Uninstallation | Package removal |
| 06 | Execution | Native package execution |
| 07 | Python Manager | Python package commands |
| 08 | Native Manager | Native package commands |
| 09 | Ecosystem | Package architecture |
| 10 | Repository | Official repository |

---

## 01. ⚙️ NEXVION CLI

| No. | Command | Description |
|:---:|---|---|
| 01 | `nex` | Launch Nexvion CLI |
| 02 | `nex --version` | Display Nexvion version |

---

## 02. 🐍 PYTHON PACKAGE MANAGEMENT

Python package operations use the `-py` argument.

| No. | Operation | Syntax | Description |
|:---:|---|---|---|
| 01 | Version | `nex -py package_name --version` | Display package version |
| 02 | Search | `nex search -py package_name` | Search Python package |
| 03 | Install | `nex install -py package_name` | Install Python package |
| 04 | Uninstall | `nex uninstall -py package_name` | Remove Python package |

### Examples

| Operation | Example |
|---|---|
| Version | `nex -py numpy --version` |
| Search | `nex search -py numpy` |
| Install | `nex install -py numpy` |
| Uninstall | `nex uninstall -py numpy` |

---

## 03. 💻 NATIVE PACKAGE MANAGEMENT

Native package operations do not require the `-py` argument.

| No. | Operation | Syntax | Description |
|:---:|---|---|---|
| 01 | Search | `nex search package_name` | Search native package |
| 02 | Install | `nex install package_name` | Install native package |
| 03 | Uninstall | `nex uninstall package_name` | Remove native package |
| 04 | Version | `nex package --version package_name` | Display package version |
| 05 | Run | `nex run package_name` | Execute installed package |

### Examples

| Operation | Example |
|---|---|
| Search | `nex search nexEdit` |
| Install | `nex install nexEdit` |
| Uninstall | `nex uninstall nexEdit` |
| Version | `nex package --version nexEdit` |
| Run | `nex run nexEdit` |

---

## 04. 📦 PACKAGE ECOSYSTEM

Nexvion maintains two separate package ecosystems.

<table>
<thead>
<tr>
<th align="center">🐍 Python Packages</th>
<th align="center">💻 Native Packages</th>
</tr>
</thead>
<tbody>
<tr>
<td align="center"><code>pkgs-py/</code></td>
<td align="center"><code>pkgs-nex/</code></td>
</tr>
<tr>
<td align="center">Python modules</td>
<td align="center">Native applications</td>
</tr>
<tr>
<td align="center"><code>-py</code> required</td>
<td align="center">No <code>-py</code> argument</td>
</tr>
</tbody>
</table>

---

## 05. 📚 COMPLETE COMMAND INDEX

| No. | Command | Category |
|:---:|---|---|
| 01 | `nex` | CLI |
| 02 | `nex --version` | Version |
| 03 | `nex -py package_name --version` | Python |
| 04 | `nex search -py package_name` | Python |
| 05 | `nex install -py package_name` | Python |
| 06 | `nex uninstall -py package_name` | Python |
| 07 | `nex search package_name` | Native |
| 08 | `nex install package_name` | Native |
| 09 | `nex uninstall package_name` | Native |
| 10 | `nex package --version package_name` | Native |
| 11 | `nex run package_name` | Native |

---

## 06. 🌐 OFFICIAL REPOSITORY

| Resource | URL |
|---|---|
| GitHub | https://github.com/uddinmdsamal-wq/nexvion-apt |
| APT Repository | https://uddinmdsamal-wq.github.io/nexvion-apt/ |
| Installer | https://uddinmdsamal-wq.github.io/nexvion-apt/install.sh |

---

## 🏗️ NEXVION

<p align="center">
<strong>BUILD → MANAGE → INNOVATE</strong><br><br>
Official Nexvion Documentation<br>
Version 1.8.2
</p>

---

<p align="center">
<sub>Only established commands are documented.</sub>
</p>