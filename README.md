# 🚀 OpenCode 工作流技能包

> 把 Claude Code 懶人包 #07「初始化班級工具工作模式」的精神移植到 **OpenCode**。
>
> 三個技能，讓你的 OpenCode 擁有「開工 → 工作 → 收工」的完整工作節奏。

---

## 📦 內含技能

| 技能 | 觸發關鍵字 | 做什麼 |
|------|-----------|--------|
| **startup** | 開工、開始、上次做到哪、我們繼續、接續 | 讀知識庫 + 建今日每日筆記 + git 狀態 + 建議下一步 |
| **shutdown** | 收工、結束、同步、先到這裡 | 盤點工作 → 更新每日筆記 → 更新知識庫 → commit + push |
| **project-init** | 初始化、開新專案、建新工具、新專案 | 從零建 GDrive 目錄 + AGENTS.md + GitHub repo + Pages + Obsidian 工作筆記 |

---

## 🔧 安裝方式

### 方式一：自動安裝（推薦）

```powershell
# 下載並執行安裝腳本
irm https://raw.githubusercontent.com/homiwu-ui/opencode-workspace-skills/main/install.ps1 | iex
```

### 方式二：手動安裝

```powershell
# 1. 下載整個 repo 到暫存
git clone https://github.com/homiwu-ui/opencode-workspace-skills.git %TEMP%\opencode-skills

# 2. 複製技能檔到 OpenCode 全域技能目錄
Copy-Item -Recurse -Force "%TEMP%\opencode-skills\skills\*" "$env:USERPROFILE\.config\opencode\skills\"

# 3. 重啟 OpenCode
```

### 方式三：逐個複製

把 `skills/` 下的三個資料夾複製到 `%USERPROFILE%\.config\opencode\skills\`，重啟 OpenCode 即可。

---

## ✅ 安裝驗證

重啟 OpenCode 後，依序測試：

```
你：開工
→ AI 應讀取知識庫 log.md + 建立今日每日筆記 + 報 git 狀態

你：收工
→ AI 應盤點工作 → 更新 Obsidian → commit + push

你：初始化
→ AI 應問專案名稱 → 建立完整工作環境
```

---

## 📂 檔案結構

```
skills/
├── startup/
│   └── SKILL.md          # 開工接續技能
├── shutdown/
│   └── SKILL.md          # 收工同步技能
└── project-init/
    └── SKILL.md          # 專案初始化技能
```

安裝後位置：
```
%USERPROFILE%\.config\opencode\skills\
├── startup/SKILL.md
├── shutdown/SKILL.md
└── project-init/SKILL.md
```

---

## ⚙️ 前置需求

- [OpenCode](https://opencode.ai) 已安裝
- Obsidian vault 在 `G:\我的雲端硬碟\2nddrain`（含「知識庫/」、「每日筆記/」目錄）
- Obsidian MCP 伺服器已設定（工具名：`obsidian`，支援 `obsidian_read_note`、`obsidian_write_note`、`obsidian_patch_note`）
- Git + GitHub CLI (`gh`) 已安裝並登入
- GitHub CLI 有 `repo`、`workflow` 權限

---

## 🧠 設計原則

### startup 與 shutdown 是對偶關係

| 面向 | startup | shutdown |
|------|---------|----------|
| 主要動作 | 摘要上次工作 | 摘要今天工作 |
| 每日筆記 | 建立/讀取 | **寫入**完成事項 |
| 知識庫 log.md | **讀取** | **寫入**操作紀錄 |
| Git | `status` + `fetch`（不 pull） | `add` + `commit` + `push` |
| 對外副作用 | **無**（只讀） | 推 GitHub + 改 Obsidian |

### project-init 獨立運作

初始化只負責建「三個家」的空殼，不裝工具也不塞資料。

---

---
## 🔄 對照原版 #07 懶人包

| 編號 | 功能 | Claude Code 做法 | Opencode 可行？ | 說明 |
|:----:|------|-----------------|:--------------:|------|
| **0** | 環境檢查 | `git --version`, `gh auth status` 等 | ✅ | 同等，shell 指令都可用 |
| **1** | 建 GDrive 總資料夾 | `mkdir -p` | ✅ | 同等 |
| **2** | 建 CLAUDE.md + .gitignore | 寫入檔案 | ✅ | Opencode 也吃 CLAUDE.md |
| **3** | git init + gh repo create + push | 標準 git + gh | ✅ | 同等 |
| **4** | Obsidian 對應資料夾 + 工作筆記 | 本機 mkdir + 寫 md | ✅ | 有 obsidian MCP，更強 |
| **5** | shutdown SKILL.md（收工） | `~/.claude-skills/shutdown/` | ✅ | 改放 `~/.config/opencode/skills/` |
| **5.1** | startup SKILL.md（開工） | `~/.claude-skills/startup/` | ✅ | 同上，description 驅動 |
| **5.2** | 重啟載入 skill | 關閉重啟 Claude Code | ✅ | Opencode 重啟即掃描 |
| **5.5** | SessionEnd hook（安全網） | `settings.json hooks.SessionEnd` | ❌ | **Opencode 無 hooks 機制** |
| **6** | 建工具子資料夾 | `mkdir -p tools/xxx/` | ✅ | 同等 |
| **7** | 做第一個工具 + push + Pages | AI 寫 code + `gh` CLI | ✅ | 同等 |
| **8** | 驗證收工流程 | 手動說「收工」測試 | ✅ | 依 description 觸發 |

> **唯一缺項：SessionEnd hook** — Claude Code 關閉時自動 git commit 的安全網。Opencode 無對應 hooks 機制，忘記說「收工」就是真的沒同步。

---

## ❌ Opencode 限制

相較 Claude Code，Opencode 目前沒有以下機制：

- **SessionEnd hook**：關閉程式時自動 commit 的安全網（Claude Code 可透過 `settings.json hooks.SessionEnd` 實作）
- **`/` 命令註冊**：技能觸發完全依賴 AI 對 `description` 的理解，而非明確的命令綁定

---

## 📜 授權

MIT
