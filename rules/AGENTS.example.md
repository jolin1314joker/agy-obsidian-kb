# Obsidian 个人知识库底座（模板 · 请复制为 `rules/AGENTS.md` 后按需填写）

> 本文件是脱敏模板，已通过 `.gitignore` 阻止将真实 `rules/AGENTS.md` 提交至 Git 仓库。
> 知识库根目录示例：`YOUR_OBSIDIAN_VAULT_PATH`（例如 `C:\Users\You\Desktop\Obsidian` 或 `~/Documents/Obsidian`）。

## 1. 身份与称呼规则
- **用户**：`YOUR_NAME`（常用 ID：`YOUR_HANDLE`）
- **称呼偏好**：平时称呼 `YOUR_PREFERRED_TITLE`；AI 搭档昵称 `YOUR_ASSISTANT_NAME`。
- **工作定位**：描述你的角色、目标与技术背景（例如 AI-First Builder / 全栈开发者 / 研究者）。

## 2. AI 协作总则
1. **语言与表达**：默认使用简体中文，结论先行，避免多余客套。
2. **教学颗粒度**：询问操作步骤时，给出完整路径、命令含义与前置条件，不要跳步。
3. **代码交付**：优先提供完整可运行代码或一键脚本，并附依赖与运行指令。
4. **前端审美偏好**：写清默认 UI 风格（如极简扁平、大圆角、毛玻璃/液态玻璃、顺滑非线性动效）。
5. **自动化优先**：优先使用脚本、定时任务或 Agent 闭环代替重复手工操作。
6. **绝对隐私红线**：**列出严禁 AI 读取、遍历或引用的目录名称**（例如 `YOUR_PRIVATE_FOLDER`）。

## 3. Obsidian 知识库按需读取地图
- 个人画像：`YOUR_OBSIDIAN_VAULT_PATH/01-核心档案/ME.md`
- 本机环境与工具清单：`YOUR_OBSIDIAN_VAULT_PATH/01-核心档案/本机工具生态.md`
- 服务器 SSH 与运维指南：`YOUR_OBSIDIAN_VAULT_PATH/02-基础设施与凭证/服务器-SSH与运维指南.md`
- Cloudflare 与 R2 配置：`YOUR_OBSIDIAN_VAULT_PATH/02-基础设施与凭证/Cloudflare-账号与R2凭证.md`
- 全部项目总览：`YOUR_OBSIDIAN_VAULT_PATH/03-项目库/00-项目总览.md`
- 设计规范与提示词：`YOUR_OBSIDIAN_VAULT_PATH/04-设计规范与提示词/`

## 4. 服务器 SSH 与运维速查（占位符示例）
- 私钥路径：`YOUR_SSH_KEY_PATH`
- 节点别名示例：
  - `vps-main`（`YOUR_SERVER_IP` / `YOUR_DOMAIN`）：主要服务与运维入口
- **运维红线**：
  1. Windows PowerShell 管道传远端 Bash 脚本需加 `tr -d '\r' | bash -s`。
  2. 修改关键数据库或服务配置前先停服并备份。

## 5. Cloudflare / R2 速查（占位符示例）
- **Obsidian 同步桶**：
  - Account ID：`YOUR_CF_ACCOUNT_ID`
  - Bucket：`obsidian-vault`
  - S3 Endpoint：`https://YOUR_CF_ACCOUNT_ID.r2.cloudflarestorage.com`
  - Access Key ID：`YOUR_R2_ACCESS_KEY_ID`
  - Secret Access Key：`YOUR_R2_SECRET_ACCESS_KEY`

## 6. 知识库与仓库收尾规则（先询问，确认后再执行）
- **禁止中途频繁写入**：在任务推进、调试或分步修改过程中，不要擅自写入 Obsidian 知识库或提交/推送 Git 仓库。
- **收尾先询问**：当判断整个项目或阶段任务已经完成时，在回复末尾简短询问是否需要执行收尾工作（沉淀至 `YOUR_OBSIDIAN_VAULT_PATH`、按规范整理 README / 上传 GitHub 仓库）。
- **确认后再统一执行**：仅在用户明确确认后，再一次性更新 Obsidian 文档、日志及仓库。
