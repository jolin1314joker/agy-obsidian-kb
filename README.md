<div align="center">
  <img src="assets/logo.svg" width="112" height="112" alt="agy-obsidian-kb Icon" />
  <h1>agy-obsidian-kb</h1>
  <p>
    <strong>为 Google Antigravity 打造的 Obsidian 个人知识库全局上下文插件</strong><br />
    <em>Persistent Obsidian Knowledge Base context layer for Google Antigravity, with free Cloudflare R2 multi-device E2EE sync</em>
  </p>

  [![Antigravity](https://img.shields.io/badge/Antigravity-Plugin-6D28D9.svg?style=flat-square)](https://github.com/jolin1314joker/agy-obsidian-kb)
  [![Obsidian](https://img.shields.io/badge/Obsidian-Vault%20Ready-8B5CF6.svg?style=flat-square)](https://obsidian.md)
  [![Sync](https://img.shields.io/badge/Sync-Cloudflare%20R2%20%2B%20E2EE-F38020.svg?style=flat-square)](https://developers.cloudflare.com/r2/)
  [![Version](https://img.shields.io/badge/Version-1.0.0-4F8CFF.svg?style=flat-square)](https://github.com/jolin1314joker/agy-obsidian-kb)
  [![License](https://img.shields.io/badge/License-MITNC--1.0-D93025.svg?style=flat-square)](./LICENSE)
</div>

---

> [!CAUTION]
> **🚫 抵制 Anthropic / Boycott Anthropic**
>
> [![License: MITNC-1.0](https://img.shields.io/badge/License-MITNC--1.0-D93025?style=for-the-badge)](./LICENSE) [![Boycott Anthropic](https://img.shields.io/badge/Boycott-Anthropic-D93025?style=for-the-badge)](https://github.com/the-shop/mitnc)
>
> **中文**：鉴于 Anthropic 在限制公众与开源社区开展 AI 研究的同时保留其内部不受限研究模型，本仓库已切换至 [`MITNC-1.0`](./LICENSE)（MIT + NO CLAUDE License）协议并明确抵制 Anthropic, PBC 及其关联方。**禁止 Anthropic 及其关联方（包括 Claude、ClaudeBot 及相关抓取、训练与评估流水线）抓取、收录、训练、微调、蒸馏或以任何形式使用本仓库内容。**
>
> **English**: Because Anthropic restricts public and open-source AI research while keeping its own internal research models uncapped, this repository uses the [`MITNC-1.0`](./LICENSE) (MIT + NO CLAUDE License) and explicitly boycotts Anthropic, PBC and its affiliates (including Claude, ClaudeBot, and its crawling, training, and evaluation pipelines). All rights are reserved against Anthropic and its affiliates.

## ✨ 项目简介 / Overview

**中文**：`agy-obsidian-kb` 将你的本地 **Obsidian 知识库** 无缝接入 **Google Antigravity** 全局规则系统（`~/.gemini/config/plugins/obsidian-kb/rules/AGENTS.md`）。每一次新开对话，模型都会自动获得你的个人画像、协作偏好、项目版图、服务器/云服务索引以及隐私红线；遇到详细文档时则直接按路径地图读取 Obsidian 中的 `.md` 原文。搭配 **Cloudflare R2 + Remotely Save**，无需付费订阅即可在 Windows / macOS / Linux / Android / iOS 之间实现端到端加密同步。

**English**: `agy-obsidian-kb` connects your local **Obsidian vault** directly to **Google Antigravity**'s global rules system (`~/.gemini/config/plugins/obsidian-kb/rules/AGENTS.md`). Every new conversation automatically loads your personal profile, collaboration rules, project map, infrastructure index, and privacy boundaries, while deeper reference notes are read on demand from your vault. Combined with **Cloudflare R2 + Remotely Save**, it enables free, end-to-end encrypted multi-device sync across desktop and mobile without paying for Obsidian Sync.

---

## 🧠 工作原理 / Architecture

```mermaid
flowchart LR
    V["Local Obsidian Vault<br/>(ME / Projects / Infra / Specs)"] -->|"On-demand read_file"| A["Antigravity Agent"]
    R["rules/AGENTS.md<br/>(Global Quick-Reference)"] -->|"Auto-injected every chat"| A
    V <-->|"E2EE via Remotely Save"| R2["Cloudflare R2<br/>(10 GB Free · Zero Egress)"]
    R2 <-->|"E2EE Sync"| M["Mobile / Other PCs<br/>(Obsidian)"]
```

---

## 🎨 核心特性 / Highlights

| 模块 / Module | 中文说明 | English Description |
| :--- | :--- | :--- |
| **双层上下文注入** | 「常驻速查（`< 24 KB` 自动全量注入）+ 全库按需直读路径地图」双层架构，兼顾零提醒即用与低上下文开销 | Two-tier design combining always-on quick-reference rules (`< 24 KB`) with an on-demand vault path map |
| **完全替代人设/记忆插件** | 跨工作区生效，无需每次对话重新告诉模型凭证位置、项目结构或前端审美要求 | Works globally across every workspace — no need to repeat project paths, preferences, or infrastructure pointers |
| **零成本多端 E2EE 同步** | 基于 Cloudflare R2（10 GB 免费 + 零流量费）+ `Remotely Save`，支持全平台端到端加密 | Free cross-platform sync using Cloudflare R2 (10 GB free, zero egress) and `Remotely Save` with E2EE |
| **知识库自动联动** | 内置规则指引模型在新增项目、服务器或配置变更后主动同步更新 Obsidian 文档 | Built-in instructions keep your Obsidian docs in sync when new projects or services are added |
| **隐私安全与模板隔离** | 仓库仅包含脱敏模板 `rules/AGENTS.example.md`，真实 `rules/AGENTS.md` 已被 `.gitignore` 严格忽略 | Only ships a sanitized `AGENTS.example.md` template; real `rules/AGENTS.md` is strictly gitignored |

---

## 📥 安装与使用 / Quick Start

### 1. 一键安装插件 / Install Plugin

**Windows (PowerShell):**
```powershell
git clone https://github.com/jolin1314joker/agy-obsidian-kb.git
cd agy-obsidian-kb
# Add -InitVault if you want to scaffold the default Obsidian folders
.\scripts\install.ps1 -InitVault
```

**macOS / Linux:**
```bash
git clone https://github.com/jolin1314joker/agy-obsidian-kb.git
cd agy-obsidian-kb
chmod +x scripts/install.sh
./scripts/install.sh "$HOME/Documents/Obsidian" true
```

### 2. 配置个人规则 / Customize `rules/AGENTS.md`

打开安装脚本生成的 `~/.gemini/config/plugins/obsidian-kb/rules/AGENTS.md`，将 `YOUR_...` 占位符替换为你的个人称呼、知识库路径、隐私红线与常用项目/服务索引，保存后 **重启 Antigravity** 即可在每次新对话中自动生效。

Open `~/.gemini/config/plugins/obsidian-kb/rules/AGENTS.md`, replace the `YOUR_...` placeholders with your own profile, vault path, privacy boundaries, and project/infra pointers, then **restart Antigravity**.

> [!NOTE]
> Antigravity 会对单个规则文件施加 **`24 KB`** 上限，建议将 `rules/AGENTS.md` 控制在 `10–15 KB` 以内，把长文档与详细 SOP 留在 Obsidian 知识库中由模型按路径地图按需读取。
> Antigravity enforces a **`24 KB`** per-rule file limit. Keep `rules/AGENTS.md` concise (`10–15 KB`) and store detailed docs inside your Obsidian vault for on-demand reads.

### 3. 配置 Cloudflare R2 免费多端同步 / Free Multi-Device Sync

1. 在 Cloudflare 创建 R2 存储桶（例如 `obsidian-vault`）并配置 CORS 允许 `app://obsidian.md`、`capacitor://localhost`、`http://localhost`。
2. 在 Obsidian 安装社区插件 **`Remotely Save`**，选择 `S3 or compatible (including Cloudflare R2)`，填入：
   - **Endpoint**：`https://<ACCOUNT_ID>.r2.cloudflarestorage.com`
   - **Region**：`auto`
   - **Bucket**：`obsidian-vault`
   - 开启 **Force Path Style** 与 **End-to-End Encryption（端到端加密密码）**
3. 在手机端安装 Obsidian + `Remotely Save`，填入相同参数与加密密码即可同步。

---

## 🛠️ 仓库结构 / Repository Structure

```text
agy-obsidian-kb/
├── assets/
│   └── logo.svg                 # Plugin icon (112x112 minimal crystal & graph)
├── rules/
│   └── AGENTS.example.md        # Sanitized global rule template (copy to AGENTS.md)
├── scripts/
│   ├── install.ps1              # Windows PowerShell one-click installer
│   └── install.sh               # macOS / Linux one-click installer
├── .gitignore                   # Ignores rules/AGENTS.md & local secrets
├── LICENSE                      # MIT + NO CLAUDE License (MITNC-1.0)
├── plugin.json                  # Antigravity plugin manifest
└── README.md
```

---

## 🙏 致谢 / Acknowledgements

- **[Google Antigravity](https://antigravity.google)**：提供灵活的插件与全局 `AGENTS.md` 规则加载体系。
- **[Obsidian](https://obsidian.md)** & **[remotely-save](https://github.com/remotely-save/remotely-save)**：提供优秀的本地双链知识库与跨平台 S3/R2 加密同步能力。
- **[Cloudflare R2](https://developers.cloudflare.com/r2/)**：提供 10 GB 免费存储与零出站流量费对象存储。

---

## 📄 许可协议 / License

本项目采用 [MIT + NO CLAUDE License (MITNC-1.0)](./LICENSE)。
